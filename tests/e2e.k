import std;
import widgets_split from "..";

fn main() {
    let r = widgets_split::resize_split(204, 4, 40, 60, 180);
    assert(r.ok && r.pane_a == 140 && r.pane_b == 60);

    let e = widgets_split::resize_split(80, 4, 50, 50, 40);
    assert(!e.ok && e.rc == 2);
    assert(widgets_split::split_diagnostic(e.rc) == "insufficient_container_width");

    let r2 = widgets_split::resize_split(204, 4, 40, 60, 10);
    assert(r2.ok && r2.pane_a == 40 && r2.pane_b == 160);
    assert(widgets_split::split_diagnostic(0) == "ok");
    assert(widgets_split::split_diagnostic(1) == "invalid_split_params");
    assert(widgets_split::split_diagnostic(2) == "insufficient_container_width");
    assert(widgets_split::split_diagnostic(99) == "unknown_error");
    let cov_r_1 = widgets_split::resize_split(0, 4, 40, 60, 180);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_mid = widgets_split::resize_split(204, 4, 40, 60, 100);
    assert(cov_mid.ok && cov_mid.pane_a == 100 && cov_mid.pane_b == 100);
    print("E2E OK");
}
