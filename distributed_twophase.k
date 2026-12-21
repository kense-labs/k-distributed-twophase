namespace distributed_twophase;

import std;
import .internal.distributed_twophase_core;

struct CommitDecision {
    ok:        bool = false,
    rc:        i64  = 0,
    committed: bool = false,
    yes_votes: i64  = 0,
}

inline fn twophase_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid participant count or vote code"; }
    return "unanimous YES not reached; transaction aborted";
}

inline fn prepare_commit(votes: const i64[:], n: i64) -> CommitDecision {
    if n <= 0 || n > 8 || n > votes.len {
        return CommitDecision { ok: false, rc: 1, committed: false, yes_votes: 0 };
    }
    var yes_cnt: i64 = 0;
    for i in 0..n {
        if !distributed_twophase_core::valid_vote(votes[i]) {
            return CommitDecision { ok: false, rc: 1, committed: false, yes_votes: 0 };
        }
        if votes[i] == 1 { yes_cnt += 1; }
    }
    if yes_cnt == n {
        return CommitDecision { ok: true, rc: 0, committed: true, yes_votes: yes_cnt };
    }
    return CommitDecision { ok: false, rc: 2, committed: false, yes_votes: yes_cnt };
}
