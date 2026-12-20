namespace graph_cut;

import std;
import .internal.graph_cut_core;

struct CutResult {
    ok:           bool = false,
    rc:           i64  = 0,
    cut_capacity: i64  = 0,
    s_side_nodes: i64  = 0,
}

fn cut_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid source/sink vertices for min-cut";
}

fn min_cut(cap: const i64[:], n: i64, src: i64, sink: i64) -> CutResult {
    if n <= 1 || n > 8 || cap.len < 64 || src < 0 || src >= n || sink < 0 || sink >= n || src == sink {
        return CutResult { ok: false, rc: 1, cut_capacity: 0, s_side_nodes: 0 };
    }
    var res: i64[64] = [0; 64];
    for i in 0..64 { res[i] = cap[i]; }
    var parent: i64[8] = [-1; 8];
    var flow:   i64    = 0;
    while graph_cut_core::bfs_path(res[..], n, src, sink, parent[..]) {
        var b: i64 = 1000000;
        var v = sink;
        while v != src {
            let u = parent[v];
            if res[u * 8 + v] < b { b = res[u * 8 + v]; }
            v = u;
        }
        v = sink;
        while v != src {
            let u = parent[v];
            res[u * 8 + v] -= b;
            res[v * 8 + u] += b;
            v = u;
        }
        flow += b;
    }
    var vis: bool[8] = [false; 8];
    var q:   i64[8]  = [0; 8];
    var h:   i64     = 0; var t: i64 = 0;
    vis[src] = true; q[t] = src; t += 1;
    while h < t {
        let u = q[h]; h += 1;
        for v in 0..n {
            if !vis[v] && res[u * 8 + v] > 0 { vis[v] = true; q[t] = v; t += 1; }
        }
    }
    var s_cnt: i64 = 0;
    for i in 0..n { if vis[i] { s_cnt += 1; } }
    return CutResult { ok: true, rc: 0, cut_capacity: flow, s_side_nodes: s_cnt };
}
