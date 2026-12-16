import os
import tempfile
import unittest
from unittest import mock

from helpers import app  # noqa: F401  (sets up the test environment)
from aniserver import library


class DeleteLeftovers(unittest.TestCase):
    def test_removes_a_leftover_title_folder_inside_the_library_only(self):
        with tempfile.TemporaryDirectory() as root, tempfile.TemporaryDirectory() as outside:
            show = os.path.join(root, "Some Show")
            os.makedirs(os.path.join(show, "Season 1"))
            open(os.path.join(show, "Season 1", "e1.mkv"), "w").close()
            stray = os.path.join(outside, "Other")
            os.makedirs(stray)
            log = os.path.join(outside, "deleted.log")
            with mock.patch.object(library, "MEDIA_ROOTS", [os.path.realpath(root)]), \
                    mock.patch.object(library, "DELETE_LOG", library.Path(log)):
                library.finish_delete(stray, "Other", "alice")
                library.finish_delete(root, "Root", "alice")
                library.finish_delete(show, "Some Show", "alice")
            self.assertTrue(os.path.isdir(stray))
            self.assertTrue(os.path.isdir(root))
            self.assertFalse(os.path.exists(show))
            self.assertIn("Some Show", open(log).read())


if __name__ == "__main__":
    unittest.main()
