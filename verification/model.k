import std;
import embedded_flash from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sizes = [0, 3, 16, 68];
    for er in 0..2 {
        for pf in 0..2 {
            for si in 0..4 {
                let sz = sizes[si];
                var f = embedded_flash::FlashBank { .. };
                f.erased[0] = er;
                let al = sz > 0 && sz <= 64 && sz % 4 == 0;
                let exp = al && er == 1 && pf == 0;
                let r = embedded_flash::write_page(f, 0, sz, pf == 1);
                let post = if exp { r.rc == 0 && f.committed[0] == sz && f.erased[0] == 0 } else { r.rc > 0 && f.committed[0] == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
