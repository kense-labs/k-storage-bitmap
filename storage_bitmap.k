namespace storage_bitmap;

import std;
import .internal.storage_bitmap_core;

struct BitmapMatch {
    ok:           bool = false,
    rc:           i64  = 0,
    result_bits:  i64  = 0,
    matched_rows: i64  = 0,
    first_row:    i64  = -1,
}

inline fn bitmap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid bitmap operator or negative mask";
}

// op: 0=AND, 1=OR, 2=AND_NOT
inline fn match_bitmap(a: i64, b: i64, op: i64) -> BitmapMatch {
    if op < 0 || op > 2 {
        return BitmapMatch { ok: false, rc: 1, result_bits: 0, matched_rows: 0, first_row: -1 };
    }
    if a < 0 || b < 0 {
        return BitmapMatch { ok: false, rc: 1, result_bits: 0, matched_rows: 0, first_row: -1 };
    }
    var res: i64 = 0;
    if op == 0 { res = a & b; }
    else if op == 1 { res = a | b; }
    else { res = a & (~b); }
    let cnt = storage_bitmap_core::popcount32(res);
    let fst = storage_bitmap_core::first_bit(res);
    return BitmapMatch { ok: true, rc: 0, result_bits: res, matched_rows: cnt, first_row: fst };
}
