import std;
import build_publish from "..";

fn main() {
    let ok = build_publish::verify_release(true, true, true, true, true);
    assert(ok.ok && ok.missing_checks == 0);

    let dirty = build_publish::verify_release(false, true, true, true, true);
    assert(!dirty.ok && dirty.rc == 1 && dirty.missing_checks == 1);
    assert(build_publish::publish_diagnostic(dirty.rc) == "dirty_worktree_or_missing_lockfile");
    print("E2E OK");
}
