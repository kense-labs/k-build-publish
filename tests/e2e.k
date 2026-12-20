import std;
import build_publish from "..";

fn main() {
    let ok = build_publish::verify_release(true, true, true, true, true);
    assert(ok.ok && ok.missing_checks == 0);

    let dirty = build_publish::verify_release(false, true, true, true, true);
    assert(!dirty.ok && dirty.rc == 1 && dirty.missing_checks == 1);
    assert(build_publish::publish_diagnostic(dirty.rc) == "dirty_worktree_or_missing_lockfile");
    assert(build_publish::publish_diagnostic(2) == "tests_or_verification_not_passed");
    assert(build_publish::publish_diagnostic(3) == "invalid_semver_tag");
    assert(build_publish::publish_diagnostic(99) == "unknown_error");
    let e2 = build_publish::verify_release(true, true, false, true, true);
    assert(!e2.ok && e2.rc == 2);
    let e3 = build_publish::verify_release(true, true, true, true, false);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
