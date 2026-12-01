{ ... }: {
  flake.modules.homeManager.firefox =
    {
      config,
      lib,
      options,
      pkgs,
      ...
    }:
    let
      hasStylix = options ? stylix.targets.firefox.colorTheme.enable;
      useStylix =
        hasStylix
        && config.stylix.enable
        && config.stylix.targets.firefox.enable
        && config.stylix.targets.firefox.colorTheme.enable;
    in
    {
      config = {
        programs.firefox = {
          enable = true;
          languagePacks = [
            "de"
            "en-US"
          ];

          policies = {
            # Updates
            AppAutoUpdate = false;
            BackgroundAppUpdate = false;

            # UI and behavior
            DisplayMenuBar = "never";
            DontCheckDefaultBrowser = true;
            HardwareAcceleration = false;
            OfferToSaveLogins = false;
            DefaultDownloadDirectory = "\${home}/Downloads";
            DisplayBookmarksToolbar = "always";
            DisableProfileImport = true;

            FirefoxHome = {
              Locked = true;
              Search = false;
              TopSites = true;
              SponsoredTopSites = false;
              Highlights = false;
              Stories = false;
              SponsoredStories = false;
            };

            # Extensions
            ExtensionSettings =
              let
                moz = slug: "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
              in
              {
                # uBlock Origin
                "uBlock0@raymondhill.net" = {
                  install_url = moz "ublock-origin";
                  installation_mode = "force_installed";
                };

                # Bitwarden
                "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
                  install_url = moz "bitwarden-password-manager";
                  installation_mode = "normal_installed";
                };

                # Dark Reader
                "addon@darkreader.org" = {
                  install_url = moz "darkreader";
                  installation_mode = "normal_installed";
                };

                # Material Icons for GitHub
                "{eac6e624-97fa-4f28-9d24-c06c9b8aa713}" = {
                  install_url = moz "material-icons-for-github";
                  installation_mode = "normal_installed";
                };

                # Better Videos for Instagram
                "7f5862eb-3ab3-424c-aa6b-cf9311fba52f@emirkabal.com" = {
                  install_url = moz "better-videos-for-instagram";
                  installation_mode = "normal_installed";
                };
              }
              // lib.optionalAttrs (!useStylix) {
                # Tokyo Night fallback
                "{4520dc08-80f4-4b2e-982a-c17af42e5e4d}" = {
                  install_url = moz "tokyo-night-milav";
                  installation_mode = "normal_installed";
                };
              };

            # Extension configuration
            "3rdparty".Extensions = {
              # uBlock Origin applies this full selection on startup.
              "uBlock0@raymondhill.net".toOverwrite.filterLists = [
                "ublock-filters"
                "ublock-badware"
                "ublock-privacy"
                "ublock-unbreak"
                "ublock-quick-fixes"
                "easylist"
                "easyprivacy"
                "urlhaus-1"
                "plowe-0"
                "adguard-cookies"
                "ublock-cookies-adguard"
              ];
            };

            # Bookmarks
            Bookmarks = [
              {
                Title = "YouTube";
                URL = "https://youtube.com";
                Placement = "toolbar";
              }
              {
                Title = "ChatGPT";
                URL = "https://chatgpt.com/";
                Placement = "toolbar";
              }
            ];
          };

          profiles.default =
            let
              wallpaper = ../../../../assets/wallpapers/blue-black-girl.png;
            in
            {
              id = 0;
              name = "default";
              isDefault = true;

              settings = {
                "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
              };

              userContent = ''
                @-moz-document url("about:home"), url("about:newtab") {
                    #root {
                        display: none !important;
                    }

                    body {
                        min-height: 100vh;
                        background-image: url("file://${wallpaper}") !important;
                        background-size:  cover !important;
                        background-position: center !important;
                        background-repeat: no-repeat !important;
                    }
                }
              '';
              search = {
                force = true;
                default = "google";
                privateDefault = "google";

                engines = {
                  "Nix Packages" = {
                    urls = [
                      {
                        template = "https://search.nixos.org/packages";
                        params = [
                          {
                            name = "channel";
                            value = "unstable";
                          }
                          {
                            name = "query";
                            value = "{searchTerms}";
                          }
                        ];
                      }
                    ];
                    icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                    definedAliases = [ "@np" ];
                  };
                  "YouTube" = {
                    urls = [
                      {
                        template = "https://youtube.com/result";
                        params = [
                          {
                            name = "search_result";
                            value = "{searchTerms}";
                          }
                        ];
                      }
                    ];
                    icon = "https://a.favicon.im/youtube.com";
                    definedAliases = [ "@yt" ];
                  };
                };
              };
            };
        };

      }
      // lib.optionalAttrs hasStylix {
        stylix.targets.firefox = {
          profileNames = lib.mkDefault [ "default" ];
          colorTheme.enable = lib.mkDefault true;
        };
      };
    };
}
