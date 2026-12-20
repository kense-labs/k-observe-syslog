import std;
import observe_syslog from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let facs: i64[4] = [-1, 0, 16, 24];
    let sevs: i64[3] = [0, 7, 8];
    for fi in 0..4 {
        for si in 0..3 {
            for mi in 0..3 {
                let f = facs[fi];
                let s = sevs[si];
                let msg = if mi == 0 { "" } else if mi == 1 { "ping" } else { "0123456789abcdefgh" };
                let valid_fs = f >= 0 && f <= 23 && s >= 0 && s <= 7;
                let pri = f * 8 + s;
                let hdr: i64 = if pri < 10 { 6 } else if pri < 100 { 7 } else { 8 };
                let exp = valid_fs && mi != 0 && (hdr + msg.len <= 20);
                let r = observe_syslog::send_event(f, s, msg, 20);
                let post = if exp {
                    r.rc == 0 && r.pri == pri && r.packet_len == hdr + msg.len
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
