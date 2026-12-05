{ pkgs, ... }:

let
  addons = pkgs.nur.repos.rycee.firefox-addons;

  sharedSearch = {
    force = true;
    default = "ddg";
    privateDefault = "ddg";
  };

  sharedSettings = {
    "extensions.autoDisableScopes" = 0;
  };

  # Shared profile definitions (Firefox + Librewolf)
  sharedProfiles = {
    personal = {
      id = 0;
      name = "Personal";
      isDefault = true;
      search = sharedSearch;
      settings = sharedSettings;

      extensions.packages = with addons; [
        adnauseam
        sponsorblock
        decentraleyes
        bitwarden
        gruvbox-dark-theme
      ];
    };

    work = {
      id = 1;
      name = "Work";
      search = sharedSearch;
      settings = sharedSettings;

      extensions.packages = with addons; [
        ublock-origin
        bitwarden
        catppuccin-mocha-mauve
      ];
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
      profiles = builtins.mapAttrs (
        name: profile:
        profile
        // {
          # Merge with Firefox-only settings
          settings = profile.settings // {
            "app.shield.optoutstudies.enabled" = false;
            "app.normandy.enabled" = false;
            "browser.startup.homepage" = "about:blank";
            "browser.newtabpage.activity-stream.showSponsored" = false;
            "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
            "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
            "browser.search.suggest.enabled" = false;
            "browser.urlbar.suggest.searches" = false;
            "datareporting.healthreport.uploadEnabled" = false;
            "datareporting.policy.dataSubmissionEnabled" = false;
            "extensions.pocket.enabled" = false;
            "network.prefetch-next" = false;
            "network.dns.disablePrefetch" = true;
            "privacy.resistFingerprinting" = true;
            "privacy.trackingprotection.enabled" = true;
            "privacy.trackingprotection.pbmode.enabled" = true;
            "privacy.trackingprotection.cryptomining.enabled" = true;
            "privacy.trackingprotection.fingerprinting.enabled" = true;
            "toolkit.telemetry.enabled" = false;
            "toolkit.telemetry.unified" = false;
            "toolkit.telemetry.archive.enabled" = false;
          };
        }
      ) sharedProfiles;

      policies = {
        # Updates and background services
        AppAutoUpdate = false;
        BackgroundAppUpdate = false;
        DisableAppUpdate = true;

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
        };
      };
    };

    librewolf = {
      enable = true;
      configPath = ".config/librewolf/librewolf";
      profiles = sharedProfiles;

      settings = {
        "privacy.clearOnShutdown.history" = false;
        "privacy.clearOnShutdown.cookies" = false;
      };
    };
  };
}
