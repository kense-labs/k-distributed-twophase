namespace distributed_twophase_core;

import std;

// vote: 0=lost/timeout, 1=YES, 2=NO
fn valid_vote(v: i64) -> bool {
    return v >= 0 && v <= 2;
}
