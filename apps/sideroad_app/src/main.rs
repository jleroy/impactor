rust_i18n::i18n!("../../locales", fallback = "en");

use crate::refresh::spawn_refresh_daemon;

use single_instance::SingleInstance;

mod appearance;
mod certificate_reset;
mod defaults;
mod macos_app;
mod refresh;
mod relaunch;
mod screen;
mod startup;
mod subscriptions;
mod tray;

/// Name of the app, as a macro so that it can be used in `concat!`.
macro_rules! app_name {
    () => {
        "Sideroad"
    };
}
pub(crate) use app_name;

pub const APP_NAME: &str = app_name!();
pub const APP_BUNDLE_ID: &str = "fr.harrycow.Sideroad";
pub const APP_NAME_VERSIONED: &str = concat!(app_name!(), " - Version ", env!("CARGO_PKG_VERSION"));

fn main() -> iced::Result {
    env_logger::init();

    rustls::crypto::ring::default_provider()
        .install_default()
        .ok();

    if let Ok(locale) = current_locale::current_locale() {
        log::info!("Setting locale to {locale}...");
        rust_i18n::set_locale(&locale);
    }

    let _single_instance = match SingleInstance::new(&crate::relaunch::single_instance_key()) {
        Ok(instance) => {
            if !instance.is_single() {
                if let Err(err) = crate::relaunch::notify_running_instance() {
                    log::warn!("Failed to signal existing instance: {err}");
                }
                log::info!("Another instance is already running; exiting.");
                return Ok(());
            }
            Some(instance)
        }
        Err(err) => {
            log::warn!("Failed to acquire single-instance lock: {err}");
            None
        }
    };

    // For notifications on macOS.
    notify_rust::get_bundle_identifier_or_default(APP_NAME);
    notify_rust::set_application(APP_BUNDLE_ID).ok();

    let (_daemon_handle, connected_devices) = spawn_refresh_daemon();
    screen::set_refresh_daemon_devices(connected_devices);

    run_daemon()
}

fn run_daemon() -> iced::Result {
    iced::daemon(
        screen::Sideroad::new,
        screen::Sideroad::update,
        screen::Sideroad::view,
    )
    .subscription(screen::Sideroad::subscription)
    .title(APP_NAME_VERSIONED)
    .theme(appearance::SideroadTheme::default().to_iced_theme())
    .settings(defaults::default_settings())
    .run()
}
