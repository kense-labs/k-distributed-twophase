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
    print("E2E OK");
}
