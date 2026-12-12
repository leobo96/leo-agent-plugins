# Archive — paths to delete

Snapshot 0fd6608 pushed leo-visual phases 1-5 (additions/modifications).
The GitHub connector cannot delete files in a snapshot, so the 75 superseded
paths (10 deleted + 65 rename sources) still exist on main.

From a Mac checkout of this repo, after pulling:

    bash archive/delete-superseded.sh
    git add -A && git commit -m "Remove superseded paths after leo-visual phases 1-5" && git push

The script removes every path in paths-to-delete.txt and this archive folder.
