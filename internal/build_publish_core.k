namespace build_publish_core;

import std;

inline fn count_missing(a: bool, b: bool, c: bool, d: bool, e: bool) -> i64 {
    return (if a { 0 } else { 1 }) + (if b { 0 } else { 1 }) + (if c { 0 } else { 1 }) + (if d { 0 } else { 1 }) + (if e { 0 } else { 1 });
}
