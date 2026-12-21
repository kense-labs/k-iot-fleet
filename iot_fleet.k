namespace iot_fleet;

import std;
import .internal.iot_fleet_core;

struct Fleet {
    capacity:  i64     = 4,
    count:     i64     = 0,
    dev_ids:   i64[16] = [0; 16],
    group_ids: i64[16] = [0; 16],
}

struct AssignResult {
    ok:           bool = false,
    rc:           i64  = 0,
    member_count: i64  = 0,
    was_existing: bool = false,
}

inline fn fleet_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_device_or_group_id"; }
    return "fleet_capacity_exceeded";
}

inline fn assign_group(f: Fleet&, dev_id: i64, group_id: i64) -> AssignResult {
    if dev_id <= 0 || group_id <= 0 || f.capacity <= 0 || f.capacity > 16 {
        return AssignResult { ok: false, rc: 1, member_count: f.count, was_existing: false };
    }
    let idx = iot_fleet_core::find_dev(f.dev_ids[..], f.count, dev_id);
    if idx >= 0 {
        f.group_ids[idx & 15] = group_id;
        return AssignResult { ok: true, rc: 0, member_count: f.count, was_existing: true };
    }
    if f.count >= f.capacity {
        return AssignResult { ok: false, rc: 2, member_count: f.count, was_existing: false };
    }
    let ci = f.count & 15;
    f.dev_ids[ci] = dev_id;
    f.group_ids[ci] = group_id;
    f.count += 1;
    return AssignResult { ok: true, rc: 0, member_count: f.count, was_existing: false };
}
