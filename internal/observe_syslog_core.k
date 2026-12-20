namespace observe_syslog_core;

import std;

fn compute_pri(facility: i64, severity: i64) -> i64 {
    return facility * 8 + severity;
}
