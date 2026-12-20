import std;
import graph_cut from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a in 0..3 {
        for b in 0..3 {
            for valid in 0..2 {
                var c: i64[64] = [0; 64];
                c[0 * 8 + 1] = a;
                c[1 * 8 + 2] = b;
                let sink = if valid == 1 { 2 } else { 0 };
                let exp = valid == 1;
                let wcut = if a < b { a } else { b };
                let ws = if a > b { 2 } else { 1 };
                let r = graph_cut::min_cut(c[..], 3, 0, sink);
                let post = if exp { r.rc == 0 && r.cut_capacity == wcut && r.s_side_nodes == ws } else { r.rc > 0 && r.s_side_nodes == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
