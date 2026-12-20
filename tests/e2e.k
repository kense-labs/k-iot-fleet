import std;
import iot_fleet from "..";

fn main() {
    var f = iot_fleet::Fleet { capacity: 2, .. };
    assert(iot_fleet::assign_group(f, 10, 1).ok);
    assert(iot_fleet::assign_group(f, 20, 1).ok);
    let upd = iot_fleet::assign_group(f, 10, 2);
    assert(upd.ok && upd.was_existing && upd.member_count == 2);

    let full = iot_fleet::assign_group(f, 30, 1);
    assert(!full.ok && full.rc == 2);
    assert(iot_fleet::fleet_diagnostic(full.rc) == "fleet_capacity_exceeded");

    let b1 = iot_fleet::assign_group(f, 0, 1);
    assert(!b1.ok && b1.rc == 1);
    assert(iot_fleet::fleet_diagnostic(0) == "ok");
    assert(iot_fleet::fleet_diagnostic(1) == "invalid_device_or_group_id");
    print("E2E OK");
}
