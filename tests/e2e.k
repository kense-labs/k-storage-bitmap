import std;
import storage_bitmap from "..";

fn main() {
    let r1 = storage_bitmap::match_bitmap(13, 11, 0);
    assert(r1.ok && r1.result_bits == 9 && r1.matched_rows == 2 && r1.first_row == 0);
    let r2 = storage_bitmap::match_bitmap(12, 4, 2);
    assert(r2.ok && r2.result_bits == 8 && r2.matched_rows == 1 && r2.first_row == 3);

    let bad = storage_bitmap::match_bitmap(1, 1, 9);
    assert(!bad.ok && bad.rc == 1);
    assert(storage_bitmap::bitmap_diagnostic(bad.rc) == "invalid bitmap operator or negative mask");
    // edge coverage
    let e_neg = storage_bitmap::match_bitmap(-1, 1, 0);
    assert(!e_neg.ok && e_neg.rc == 1);
    let r_or = storage_bitmap::match_bitmap(4, 1, 1);
    assert(r_or.ok && r_or.result_bits == 5 && r_or.matched_rows == 2 && r_or.first_row == 0);
    let r_zero = storage_bitmap::match_bitmap(4, 2, 0);
    assert(r_zero.ok && r_zero.result_bits == 0 && r_zero.matched_rows == 0 && r_zero.first_row == -1);
    print("E2E OK");
}
