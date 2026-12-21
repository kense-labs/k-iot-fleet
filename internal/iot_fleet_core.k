namespace iot_fleet_core;

import std;

inline fn find_dev(devs: const i64[:], n: i64, dev_id: i64) -> i64 {
    let lim = if n < devs.len { n } else { devs.len };
    for i in 0..lim {
        if devs[i] == dev_id { return i; }
    }
    return -1;
}
