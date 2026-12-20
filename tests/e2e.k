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
    assert(desktop_update::update_diagnostic(0) == "ok");
    assert(desktop_update::update_diagnostic(1) == "invalid_update_signature");
    assert(desktop_update::update_diagnostic(2) == "update_downgrade_rejected");
    assert(desktop_update::update_diagnostic(3) == "update_channel_mismatch");
    assert(desktop_update::update_diagnostic(99) == "unknown_error");
    let cov_r_1 = desktop_update::verify_update(0, 12, true, 1, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 3);
    let cov_ch = desktop_update::verify_update(10, 12, true, 0, 2);
    assert(!cov_ch.ok && cov_ch.rc == 3);
    print("E2E OK");
}
