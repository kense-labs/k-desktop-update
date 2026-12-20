import std;
import desktop_update from "..";

fn main() {
    let r = desktop_update::verify_update(10, 12, true, 1, 0);
    assert(r.ok && r.can_install && r.target_ver == 12);

    let down = desktop_update::verify_update(10, 9, true, 0, 0);
    assert(!down.ok && down.rc == 2);
    assert(desktop_update::update_diagnostic(down.rc) == "update_downgrade_rejected");

    let badsig = desktop_update::verify_update(10, 12, false, 0, 0);
    assert(!badsig.ok && badsig.rc == 1);
    print("E2E OK");
}
