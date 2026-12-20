import std;
import graph_cut from "..";

fn main() {
    // 0 -> 1 (cap 5) -> 2 (cap 2): min cut = 2, S = {0, 1} (2 nodes)
    var c: i64[64] = [0; 64];
    c[0 * 8 + 1] = 5; c[1 * 8 + 2] = 2;
    let r = graph_cut::min_cut(c[..], 3, 0, 2);
    assert(r.ok && r.cut_capacity == 2 && r.s_side_nodes == 2);

    let bad = graph_cut::min_cut(c[..], 3, 1, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_cut::cut_diagnostic(bad.rc) == "invalid source/sink vertices for min-cut");
    print("E2E OK");
}
