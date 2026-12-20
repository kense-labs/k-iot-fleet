namespace iot_fleet_core;

import std;

fn find_dev(devs: const i64[:], n: i64, dev_id: i64) -> i64 {
    for i in 0..n {
        if devs[i] == dev_id { return i; }
    }
    return -1;
}
