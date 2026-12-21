namespace desktop_update_core;

inline fn channel_allowed(app_chan: i64, pkg_chan: i64) -> bool {
    return pkg_chan <= app_chan; // 0=stable, 1=beta, 2=nightly
}
