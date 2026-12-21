namespace build_publish;

import std;
import .internal.build_publish_core;

struct PublishGate {
    ok:             bool = false,
    rc:             i64  = 0,
    missing_checks: i64  = 0,
}

inline fn publish_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "dirty_worktree_or_missing_lockfile"; }
    if rc == 2 { return "tests_or_verification_not_passed"; }
    if rc == 3 { return "invalid_semver_tag"; }
    return "unknown_error";
}

inline fn verify_release(clean_tree: bool, has_lock: bool, tests_ok: bool, verify_ok: bool, valid_tag: bool) -> PublishGate {
    let miss = build_publish_core::count_missing(clean_tree, has_lock, tests_ok, verify_ok, valid_tag);
    if !clean_tree || !has_lock {
        return PublishGate { ok: false, rc: 1, missing_checks: miss };
    }
    if !tests_ok || !verify_ok {
        return PublishGate { ok: false, rc: 2, missing_checks: miss };
    }
    if !valid_tag {
        return PublishGate { ok: false, rc: 3, missing_checks: miss };
    }
    return PublishGate { ok: true, rc: 0, missing_checks: 0 };
}
