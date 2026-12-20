import std;
import storage_bitmap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op in 0..4 {
        for a in 0..4 {
            for b in 0..4 {
                let exp = op >= 0 && op <= 2;
                let wbits = if op == 0 { a & b } else if op == 1 { a | b } else { a & (~b) };
                var wcnt: i64 = 0;
                var wfst: i64 = -1;
                if (wbits & 1) != 0 { wcnt += 1; wfst = 0; }
                if (wbits & 2) != 0 { wcnt += 1; if wfst == -1 { wfst = 1; } }
                let r = storage_bitmap::match_bitmap(a, b, op);
                let post = if exp {
                    r.rc == 0 && r.result_bits == wbits && r.matched_rows == wcnt && r.first_row == wfst
                } else {
                    r.rc > 0 && r.matched_rows == 0 && r.first_row == -1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
