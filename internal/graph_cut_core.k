namespace graph_cut_core;

import std;

fn bfs_path(res: const i64[:], n: i64, src: i64, sink: i64, parent: i64[:]) -> bool {
    for i in 0..n { parent[i] = -1; }
    var q: i64[8] = [0; 8];
    var h: i64    = 0; var t: i64 = 0;
    parent[src] = src; q[t] = src; t += 1;
    while h < t {
        let u = q[h]; h += 1;
        for v in 0..n {
            if parent[v] == -1 && res[u * 8 + v] > 0 {
                parent[v] = u;
                if v == sink { return true; }
                q[t] = v; t += 1;
            }
        }
    }
    return false;
}
