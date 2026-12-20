import std;
import distributed_twophase from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for v0 in 0..3 {
        for v1 in 0..3 {
            for v2 in 0..3 {
                let vs: i64[3] = [v0, v1, v2];
                let exp = v0 == 1 && v1 == 1 && v2 == 1;
                let wy = (if v0 == 1 { 1 } else { 0 }) + (if v1 == 1 { 1 } else { 0 }) + (if v2 == 1 { 1 } else { 0 });
                let r = distributed_twophase::prepare_commit(vs[..], 3);
                let post = if exp { r.rc == 0 && r.committed && r.yes_votes == 3 } else { r.rc == 2 && !r.committed && r.yes_votes == wy };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
