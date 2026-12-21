namespace desktop_update;

import std;
import .internal.desktop_update_core;

struct UpdateVerdict {
    ok:          bool = false,
    rc:          i64  = 0,
    can_install: bool = false,
    target_ver:  i64  = 0,
}

inline fn update_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_update_signature"; }
    if rc == 2 { return "update_downgrade_rejected"; }
    if rc == 3 { return "update_channel_mismatch"; }
    return "unknown_error";
}

inline fn verify_update(current_ver: i64, target_ver: i64, sig_valid: bool, app_chan: i64, pkg_chan: i64) -> UpdateVerdict {
    if !sig_valid {
        return UpdateVerdict { ok: false, rc: 1, .. };
    }
    if current_ver <= 0 || target_ver <= 0 || app_chan < 0 || app_chan > 2 || pkg_chan < 0 || pkg_chan > 2 {
        return UpdateVerdict { ok: false, rc: 3, .. };
    }
    if target_ver <= current_ver {
        return UpdateVerdict { ok: false, rc: 2, .. };
    }
    if !desktop_update_core::channel_allowed(app_chan, pkg_chan) {
        return UpdateVerdict { ok: false, rc: 3, .. };
    }
    return UpdateVerdict { ok: true, rc: 0, can_install: true, target_ver: target_ver };
}
