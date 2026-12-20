import std;
import iot_fleet from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let devs: const i64[4] = [0, 10, 20, 30];
    let grps: const i64[4] = [0, 1, 2, 3];
    for di in 0..4 {
        for gi in 0..4 {
            var f = iot_fleet::Fleet { capacity: 2, .. };
            iot_fleet::assign_group(f, 10, 1);
            iot_fleet::assign_group(f, 20, 1);
            let exists = devs[di] == 10 || devs[di] == 20;
            let exp = devs[di] > 0 && grps[gi] > 0 && exists;
            let r = iot_fleet::assign_group(f, devs[di], grps[gi]);
            let post = if exp { r.rc == 0 && r.was_existing && f.count == 2 } else { r.rc > 0 && f.count == 2 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
