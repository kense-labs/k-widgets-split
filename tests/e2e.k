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
    print("E2E OK");
}
