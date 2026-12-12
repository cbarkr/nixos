{ pkgs, ... }:

let
  addons = pkgs.nur.repos.rycee.firefox-addons;

  sharedSearch = {
    force = true;
    default = "ddg";
    privateDefault = "ddg";
  };

  sharedSettings = {
    # Enable extensions after installation
    "extensions.autoDisableScopes" = 0;

    # Keep me logged into stuff
    "privacy.sanitize.sanitizeOnShutdown" = false;
    "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
    "privacy.clearOnShutdown_v2.siteSettings" = false;

    # But still clear ephemeral data on shutdown
    "privacy.clearOnShutdown_v2.cache" = true;
    "privacy.clearOnShutdown_v2.historyFormDataAndDownloads" = true;

    # Open windows and tabs in a blank page
    "browser.startup.homepage" = "about:blank";
    "browser.newtabpage.enabled" = false;

    # Use vertical tabs
    "sidebar.verticalTabs" = true;

    # Use the Gruvbox Dark Theme by default
    # NOTE: See addons source for ID
    "extensions.activeThemeID" = "{eb8c4a94-e603-49ef-8e81-73d3c4cc04ff}";

    # Ask where to download files
    "browser.download.useDownloadDir" = false;

    # Enable HTTPS-only mode
    "dom.security.https_only_mode" = true;
    "dom.security.https_only_mode_pbm" = true;

    # Enable DoH
    "network.trr.mode" = 2; # DoH first, fallback to system DNS
    "network.trr.uri" = "https://dns.quad9.net/dns-query";

    # Disable prefetching
    "network.prefetch-next" = false;
    "network.dns.disablePrefetch" = true;
  };

  # These are already set by default on Librewolf
  firefoxSettings = {
    # Disable experiments/studies/diagnostics
    "messaging-system.rsexperimentloader.enabled" = false;
    "app.shield.optoutstudies.enabled" = false;
    "app.normandy.enabled" = false;

    # Disable search geolocation
    "browser.search.geoip.url" = "";

    # Disable "What's new" page
    "browser.startup.homepage_override.mstone" = "ignore";

    # Disable telemetry
    "toolkit.telemetry.enabled" = false;
    "toolkit.telemetry.unified" = false;
    "toolkit.telemetry.archive.enabled" = false;

    # Disable suggestions
    "browser.search.suggest.enabled" = false;
    "browser.urlbar.suggest.searches" = false;

    # Disable data reporting
    "datareporting.healthreport.uploadEnabled" = false;
    "datareporting.policy.dataSubmissionEnabled" = false;
    "datareporting.usage.uploadEnabled" = false;

    # Disable pocket
    "extensions.pocket.enabled" = false;
  };

  # Yes, I realize this establishes a relatively unique fingerprint;
  # however, I want to be able to browse the internet comfortably
  sharedExtensions = with addons; [
    bitwarden
    decentraleyes
    sponsorblock
    ublock-origin
    gruvbox-dark-theme
  ];

  sharedPolicies = {
    # Disable updates and background services
    AppAutoUpdate = false;
    BackgroundAppUpdate = false;
    DisableAppUpdate = true;

    # Enable tracking protection
    EnableTrackingProtection = {
      Value = true;
      Locked = true;
      Category = "strict";

      Cryptomining = true;
      Fingerprinting = true;
      EmailTracking = true;
      SuspectedFingerprinting = true;
    };

    # Disable "features"
    DisableFirefoxStudies = true;
    DisableTelemetry = true;
    DisableFirefoxAccounts = true;
    DisablePocket = true;
    DisableProfileImport = true;
    DisableProfileRefresh = true;
    DisableForgetButton = true;

    UserMessaging = {
      ExtensionRecommendations = false;
      FeatureRecommendations = false;
      MoreFromMozilla = false;
      SkipOnboarding = true;
      UrlbarInterventions = false;
      FirefoxLabs = false;
    };
  };

  # Predictable storeID helps bridge the old and new firefox profile implementations
  sharedProfiles = {
    personal = {
      id = 0;
      storeId = "cafebabe";
      isDefault = true;
      search = sharedSearch;
      settings = sharedSettings;
    };

    work = {
      id = 1;
      storeId = "deadbeef";
      search = sharedSearch;
      settings = sharedSettings;
    };
  };

in
{
  home = {
    # Browsers left in default configuration
    packages = with pkgs; [
      mullvad-browser
      brave
    ];
  };

  # Browsers tailored for everyday use
  programs = {
    firefox = {
      enable = true;
      configPath = ".config/mozilla/firefox";
      globalExtensions = sharedExtensions;
      policies = sharedPolicies;
      profiles = builtins.mapAttrs (
        name: profile: profile // { settings = profile.settings // firefoxSettings; }
      ) sharedProfiles;
    };

    librewolf = {
      enable = true;
      configPath = ".config/librewolf/librewolf";
      globalExtensions = sharedExtensions;
      policies = sharedPolicies;
      profiles = sharedProfiles;
    };
  };
}
