namespace widgets_split;

import std;
import .internal.widgets_split_core;

struct SplitResult {
    ok:     bool = false,
    rc:     i64  = 0,
    pane_a: i64  = 0,
    pane_b: i64  = 0,
}

inline fn split_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_split_params"; }
    if rc == 2 { return "insufficient_container_width"; }
    return "unknown_error";
}

inline fn resize_split(total_w: i64, divider_w: i64, min_a: i64, min_b: i64, req_a: i64) -> SplitResult {
    if total_w <= 0 || divider_w < 0 || min_a < 0 || min_b < 0 {
        return SplitResult { ok: false, rc: 1, .. };
    }
    let avail = total_w - divider_w;
    if min_a + min_b > avail {
        return SplitResult { ok: false, rc: 2, .. };
    }
    let a = widgets_split_core::clamp_i64(req_a, min_a, avail - min_b);
    let b = avail - a;
    return SplitResult { ok: true, rc: 0, pane_a: a, pane_b: b };
}
