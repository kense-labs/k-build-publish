import std;
import build_publish from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mask in 0..32 {
        let a = (mask & 1) != 0;
        let b = (mask & 2) != 0;
        let c = (mask & 4) != 0;
        let d = (mask & 8) != 0;
        let e = (mask & 16) != 0;
        let exp = mask == 31;
        let miss = (if a { 0 } else { 1 }) + (if b { 0 } else { 1 }) + (if c { 0 } else { 1 }) + (if d { 0 } else { 1 }) + (if e { 0 } else { 1 });
        let r = build_publish::verify_release(a, b, c, d, e);
        let post = if exp { r.rc == 0 && r.missing_checks == 0 } else { r.rc > 0 && r.missing_checks == miss };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
