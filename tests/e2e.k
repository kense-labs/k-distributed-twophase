import std;
import distributed_twophase from "..";

fn main() {
    let yes: i64[3] = [1, 1, 1];
    let r = distributed_twophase::prepare_commit(yes[..], 3);
    assert(r.ok && r.committed && r.yes_votes == 3);

    let lost: i64[3] = [1, 1, 0];
    let ab = distributed_twophase::prepare_commit(lost[..], 3);
    assert(!ab.ok && ab.rc == 2 && !ab.committed && ab.yes_votes == 2);
    assert(distributed_twophase::twophase_diagnostic(ab.rc) == "unanimous YES not reached; transaction aborted");
    // edge coverage
    let e_n = distributed_twophase::prepare_commit(yes[..], 0);
    assert(!e_n.ok && e_n.rc == 1 && distributed_twophase::twophase_diagnostic(e_n.rc) == "invalid participant count or vote code");
    let bad_v: i64[2] = [1, 9];
    let e_v = distributed_twophase::prepare_commit(bad_v[..], 2);
    assert(!e_v.ok && e_v.rc == 1);
    print("E2E OK");
}
