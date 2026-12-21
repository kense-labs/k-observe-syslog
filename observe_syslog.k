namespace observe_syslog;

import std;
import .internal.observe_syslog_core;

struct SyslogResult {
    ok:         bool = false,
    rc:         i64  = 0,
    pri:        i64  = 0,
    packet_len: i64  = 0,
}

inline fn syslog_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_facility_or_severity"; }
    if rc == 2 { return "payload_exceeds_mtu"; }
    return "unknown_error";
}

inline fn send_event(facility: i64, severity: i64, msg: const u8[:], max_bytes: i64) -> SyslogResult {
    if facility < 0 || facility > 23 || severity < 0 || severity > 7 || max_bytes < 16 {
        return SyslogResult { ok: false, rc: 1, .. };
    }
    let pri = observe_syslog_core::compute_pri(facility, severity);
    let hdr_len: i64 = if pri < 10 { 6 } else if pri < 100 { 7 } else { 8 };
    let total = hdr_len + msg.len;
    if msg.len == 0 || total > max_bytes {
        return SyslogResult { ok: false, rc: 2, pri: pri, packet_len: total };
    }
    return SyslogResult { ok: true, rc: 0, pri: pri, packet_len: total };
}
