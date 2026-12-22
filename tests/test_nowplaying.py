import importlib.machinery
import importlib.util
import io
from pathlib import Path
import sys
import time
import unittest
from unittest.mock import patch
from PIL import Image

path = Path(__file__).resolve().parents[1] / "local" / "bin" / "nowplaying"
loader = importlib.machinery.SourceFileLoader("nowplaying", str(path))
spec = importlib.util.spec_from_loader(loader.name, loader)
app = importlib.util.module_from_spec(spec)
sys.modules[loader.name] = app
loader.exec_module(app)


class Tests(unittest.TestCase):
    def setUp(self):
        self.track = app.parse(app.SEP.join(
            ["Track", "Artist", "Album", "https://example.test/cover",
             "240000000", "120000000", "Playing", "0.65"]))

    def test_metadata(self):
        self.assertEqual(self.track.duration, 240)
        self.assertEqual(self.track.position, 120)
        self.assertEqual(self.track.volume, .65)
        self.assertEqual(app.playback_label(self.track), "PLAYING  /  VOL 65%")
        self.assertIsNone(app.volume_level("nan"))
        self.assertIsNone(app.volume_level(""))
        self.assertIsNone(app.parse("broken output"))
        self.assertNotIn("\x1b", app.clean("track\x1b[31m"))

    def test_progress(self):
        p = app.progress(self.track, 32)
        self.assertIn("2:00", p)
        self.assertIn("4:00", p)
        self.assertEqual(app.width(p), 32)

    def test_keys(self):
        self.assertEqual(app.keys(b" \x1b[DBNQ"), (
            ["play-pause", "previous", "previous", "next", "quit"], b""))
        self.assertEqual(app.keys(b"\x1b["), ([], b"\x1b["))
        self.assertEqual(app.keys(b"\x1b[A\x1b[B\x1bOA\x1bOB"), (["volume-up", "volume-down", "volume-up", "volume-down"], b""))

    def test_player_commands(self):
        with patch.object(app.subprocess, "run") as run:
            run.return_value.returncode = 0
            run.return_value.stdout = ""
            self.assertTrue(app.Player("spotify").command("play-pause"))
            self.assertEqual(run.call_args.args[0], ["playerctl", "--player", "spotify", "play-pause"])
            self.assertTrue(app.Player("spotify").command("volume-up"))
            self.assertEqual(run.call_args.args[0], ["playerctl", "--player", "spotify", "volume", "0.05+"])
            self.assertTrue(app.Player("spotify").command("volume-down"))
            self.assertEqual(run.call_args.args[0], ["playerctl", "--player", "spotify", "volume", "0.05-"])

    def test_render_wide_and_narrow(self):
        for cols, rows in [(80,24), (50,30), (50,18), (24,8), (20,5)]:
            cells = app.screen(self.track, app.Cover(note="Loading cover"), cols, rows, "spotify", "blocks")
            frame = app.Display().update(cells, cols, rows, app.Cover())
            self.assertIn("Q", frame)
            if cols >= 24:
                self.assertIn("Track", frame)
        frame = app.Display().update(app.screen(None, app.Cover(), 80,24,"spotify","blocks"),80,24,app.Cover())
        self.assertIn("Waiting for spotify", frame)

    def test_truecolor_and_native_image(self):
        b = io.BytesIO()
        Image.new("RGB", (80,80), (250,30,10)).save(b,format="PNG")
        blocks=app.render_image(b.getvalue(),24,12,"blocks")
        self.assertEqual(len(blocks.rows),12)
        self.assertIn("38;2;250;30;10",blocks.rows[0])
        self.assertEqual(app.width(blocks.rows[0]),24)
        native=app.render_image(b.getvalue(),24,12,"kitty")
        self.assertTrue(native.png.startswith(b"\x89PNG"))
        sequence=app.kitty_image(native.png,123,24,12)
        self.assertIn("a=T,f=100,i=123,c=24,r=12",sequence)
        self.assertIn("a=d,d=I",app.kitty_delete(123))

    def test_incremental_updates(self):
        d=app.Display()
        cover=app.Cover(note="No cover")
        cells=app.screen(self.track,cover,80,24,"spotify","blocks")
        self.assertIn("\x1b[2J",d.update(cells,80,24,cover))
        self.assertEqual(d.update(cells,80,24,cover),"")
        changed=app.dataclasses.replace(self.track,position=121)
        new=app.screen(changed,cover,80,24,"spotify","blocks")
        delta=d.update(new,80,24,cover)
        self.assertIn("2:01",delta)
        self.assertNotIn("\x1b[2J",delta)
        self.assertNotIn("Track",delta)

    def test_nonblocking_slow_player(self):
        class Slow:
            def snapshot(self):
                time.sleep(.5)
                return self.track
            def command(self, action):
                time.sleep(.1)
                return True
        slow=Slow()
        slow.track=self.track
        p=app.PlayerIO(slow)
        try:
            start=time.monotonic()
            p.update(start)
            p.send("play-pause")
            p.update(time.monotonic())
            self.assertLess(time.monotonic()-start,.15)
            time.sleep(.18)
            p.update(time.monotonic())
            self.assertEqual(p.commands,[])
        finally:
            p.close()


if __name__ == "__main__":
    unittest.main()
