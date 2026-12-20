import std;
import desktop_update from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tv_i in 0..3 {
        for sig in 0..2 {
            for ac in 0..2 {
                for pc in 0..3 {
                    let tv = if tv_i == 0 { 8 } else if tv_i == 1 { 10 } else { 15 };
                    let exp = sig == 1 && tv > 10 && pc <= ac;
                    let r = desktop_update::verify_update(10, tv, sig == 1, ac, pc);
                    let post = if exp {
                        r.rc == 0 && r.can_install && r.target_ver == tv
                    } else {
                        r.rc > 0 && !r.can_install
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
