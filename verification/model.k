import std;
import widgets_split from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tw_i in 0..4 {
        for ma_i in 0..2 {
            for ra_i in 0..4 {
                let tw = if tw_i == 0 { 0 } else if tw_i == 1 { 50 } else if tw_i == 2 { 104 } else { 204 };
                let ma = if ma_i == 0 { 30 } else { 60 };
                let ra = ra_i * 50;
                let avail = tw - 4;
                let exp = tw > 0 && (ma + 40) <= avail;
                let r = widgets_split::resize_split(tw, 4, ma, 40, ra);
                let post = if exp {
                    r.rc == 0 && r.pane_a >= ma && r.pane_b >= 40 && r.pane_a + r.pane_b == avail
                } else {
                    r.rc > 0 && r.pane_a == 0 && r.pane_b == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
