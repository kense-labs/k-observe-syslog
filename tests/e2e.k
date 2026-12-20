import std;
import observe_syslog from "..";

fn main() {
    let r = observe_syslog::send_event(16, 6, "service ready", 128);
    assert(r.ok && r.pri == 134 && r.packet_len == 21);

    let e1 = observe_syslog::send_event(24, 6, "hi", 128);
    assert(!e1.ok && e1.rc == 1);
    assert(observe_syslog::syslog_diagnostic(e1.rc) == "invalid_facility_or_severity");

    let e2 = observe_syslog::send_event(1, 3, "0123456789abcdef", 16);
    assert(!e2.ok && e2.rc == 2);
    assert(observe_syslog::syslog_diagnostic(2) == "payload_exceeds_mtu");
    assert(observe_syslog::syslog_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
