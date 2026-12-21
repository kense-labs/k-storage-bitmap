namespace storage_bitmap_core;

import std;

inline fn popcount32(x: i64) -> i64 {
    var c: i64 = 0;
    for b in 0..32 {
        if (x & (1 << b)) != 0 { c += 1; }
    }
    return c;
}

inline fn first_bit(x: i64) -> i64 {
    for b in 0..32 {
        if (x & (1 << b)) != 0 { return b; }
    }
    return -1;
}
