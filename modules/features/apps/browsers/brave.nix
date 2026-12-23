{ moduleWithSystem, inputs, ... }: {
  perSystem =
    { pkgs, lib, ... }:
    let
      googleSearch = {
        short_name = "Google";
        keyword = ":g";
        url = "https://www.google.com/search?q={searchTerms}";
        suggestions_url = "https://www.google.com/complete/search?client=chrome&q={searchTerms}";
        favicon_url = "https://www.google.com/favicon.ico";
        input_encodings = [ "UTF-8" ];
        prepopulate_id = 1;
        safe_for_autoreplace = true;
      };

      wallpaper = ../../../../assets/wallpapers/alpha_pgr.jpg;
      wallpaperName = "alpha_pgr.jpg";

      preferences = {
        browser = {
          custom_chrome_frame = false;
          pin_split_tab_button = true;
          show_home_button = true;
          theme = {
            color_variant2 = 1;
            user_color2 = -16761601;
          };
        };

        brave = {
          brave_search.show-ntp-search = false;
          darker_mode = false;
          enable_media_router_on_restart = true;
          has_seen_brave_welcome_page = true;
          location_bar_is_wide = true;
          web_view_rounded_corners = false;

          new_tab_page = {
            background = {
              random = false;
              selected_value = wallpaperName;
              type = "custom_image";
            };
            custom_background_image_list = [ wallpaperName ];
            clock_format = "h24";
            show_clock = true;
            show_together = false;
          };

          sidebar = {
            sidebar_show_option = 3; # Never show the sidebar.
            hidden_built_in_items = [ ];
            sidebar_items = [
              {
                built_in_item_type = 1;
                type = 0;
              }
              {
                built_in_item_type = 3;
                type = 0;
              }
              {
                built_in_item_type = 4;
                type = 0;
              }
              {
                built_in_item_type = 0;
                type = 1;
                open_in_panel = false;
                title = "Settings";
                url = "chrome://settings/";
              }
            ];
          };

          tabs = {
            always_hide_tab_close_button = false;
            scrollable_horizontal_tab_strip = true;
          };

          default_private_search_provider_data = googleSearch;
        };

        default_search_provider_data.template_url_data = googleSearch;
        intl.selected_languages = "en-US,en";
        ntp.shortcust_visible = false; # Brave's preference name contains this typo.
        spellcheck.dictionaries = [ "en-US" ];
        tab_search.pinned_to_tabstrip = true;
        toolbar.pinned_actions = [
          "kActionShowChromeLabs"
          "kActionShowDownloads"
          "kActionDevTools"
          "kActionCopyUrl"
        ];
      };

      localState = {
        brave.tabs.compact_horizontal_tabs = false;
      };

      bookmarks = [
        {
          name = "GitHub";
          url = "https://github.com/";
        }
        {
          name = "GitLab";
          url = "https://gitlab.com/";
        }
        {
          name = "OneDrive";
          url = "https://onedrive.live.com/";
        }
        {
          name = "Teams";
          url = "https://teams.cloud.microsoft/";
        }
        {
          name = "Google Drive";
          url = "https://drive.google.com/";
        }
        {
          name = "Gmail";
          url = "https://gmail.com/";
        }
        {
          name = "YouTube";
          url = "https://www.youtube.com/";
        }
        {
          name = "WhatsApp";
          url = "https://web.whatsapp.com/";
        }
        {
          name = "Google Calendar";
          url = "https://calendar.google.com/";
        }
        {
          name = "Twitter";
          url = "https://x.com/";
        }
        {
          name = "Prydwen";
          url = "https://prydwen.gg/";
        }
        {
          name = "osu!";
          url = "https://osu.ppy.sh/";
        }
      ];

      bookmarkFolder = id: name: guid: children: {
        inherit
          id
          name
          guid
          children
          ;
        type = "folder";
        date_added = "0";
        date_modified = "0";
      };

      bookmarksFile = {
        version = 1;
        roots = {
          bookmark_bar = bookmarkFolder "1" "Bookmarks bar" "0bc5d13f-2cba-5d74-951f-3f233fe6c908" (
            lib.imap0 (
              index: bookmark:
              bookmark
              // {
                id = toString (index + 4);
                type = "url";
                date_added = "0";
              }
            ) bookmarks
          );
          other = bookmarkFolder "2" "Other bookmarks" "82b081ec-3dd3-529c-8475-ab6c344590dd" [ ];
          synced = bookmarkFolder "3" "Mobile bookmarks" "4cf2e351-0e85-532b-bb37-df045d8f8d0f" [ ];
        };
      };

      prefsSeed = pkgs.writeText "brave-preferences.json" (builtins.toJSON preferences);
      localStateSeed = pkgs.writeText "brave-local-state.json" (builtins.toJSON localState);
      bookmarksSeed = pkgs.writeText "brave-bookmarks.json" (builtins.toJSON bookmarksFile);

      install = "${pkgs.coreutils}/bin/install";

      # Theme
      tokyoNight = {
        bg_dark = [
          22
          22
          30
        ]; # #16161e
        bg = [
          26
          27
          38
        ]; # #1a1b26
        bg_storm = [
          31
          35
          53
        ]; # #1f2335
        bg_highlight = [
          41
          46
          66
        ]; # #292e42
        comment = [
          86
          95
          137
        ]; # #565f89
        fg_dark = [
          169
          177
          214
        ]; # #a9b1d6
        fg = [
          192
          202
          245
        ]; # #c0caf5
        blue = [
          122
          162
          247
        ]; # #7aa2f7
      };

      theme = pkgs.writeTextFile {
        name = "brave-theme-tokyo-night";
        destination = "/manifest.json";
        text = builtins.toJSON {
          manifest_version = 3;
          name = "Tokyo Night";
          version = "1.0";
          theme.colors = with tokyoNight; {
            frame = bg_dark;
            frame_inactive = bg_dark;
            frame_incognito = bg_storm;
            frame_incognito_inactive = bg_storm;
            toolbar = bg;
            toolbar_text = fg;
            toolbar_button_icon = fg_dark;
            tab_text = fg;
            background_tab = bg_dark;
            background_tab_inactive = bg_dark;
            tab_background_text = comment;
            tab_background_text_inactive = comment;
            bookmark_text = fg_dark;
            omnibox_background = bg_highlight;
            omnibox_text = fg;
            ntp_background = bg;
            ntp_text = fg;
            ntp_link = blue;
            button_background = bg_highlight;
          };
        };
      };
    in
    {
      packages.brave = inputs.wrappers.lib.wrapPackage {
        inherit pkgs;
        package = pkgs.brave;

        flagSeparator = "=";
        flags = {
          "--password-store" = "gnome-libsecret";
          "--ozone-platform-hint" = "auto";
          "--enable-wayland-ime" = true;
          "--load-extension" = "${theme}";
        };

        runShell = [
          ''
            brave_dir="''${XDG_CONFIG_HOME:-$HOME/.config}/BraveSoftware/Brave-Browser"
            if [ ! -L "$brave_dir/SingletonLock" ]; then
              [ -e "$brave_dir/Default/Preferences" ] \
                || ${install} -Dm600 ${prefsSeed} "$brave_dir/Default/Preferences"
              [ -e "$brave_dir/Local State" ] \
                || ${install} -Dm600 ${localStateSeed} "$brave_dir/Local State"
              [ -e "$brave_dir/Default/Bookmarks" ] \
                || ${install} -Dm600 ${bookmarksSeed} "$brave_dir/Default/Bookmarks"
              [ -e "$brave_dir/Default/sanitized_background_images/${wallpaperName}" ] \
                || ${install} -Dm600 ${wallpaper} "$brave_dir/Default/sanitized_background_images/${wallpaperName}"
            fi
          ''
        ];
      };
    };

  flake.modules.nixos.brave = moduleWithSystem (
    { self', ... }:
    { ... }:
    let
      policies = {
        BookmarkBarEnabled = true;

        ExtensionSettings =
          let
            cws = {
              installation_mode = "normal_installed";
              update_url = "https://clients2.google.com/service/update2/crx";
            };
          in
          {
            "nngceckbapebfimnlniiiahkandclblb" = cws; # Bitwarden
            "eimadpbcbfnmbkopoojfekhnkhdbieeh" = cws; # Dark Reader
            "bggfcpfjbdkhfhfmkjpbhnkhnpjjeomc" = cws; # Material Icons for GitHub
            "ijgmchfimkocepiapjeoehcicfnhhchp" = cws; # Better Videos for Instagram
          };

        BraveRewardsDisabled = true;
        BraveWalletDisabled = true;
        BraveVPNDisabled = true;
        BraveNewsDisabled = true;
        BraveAIChatEnabled = false;

        SafeBrowsingProtectionLevel = 1;

        SiteSearchSettings = [
          {
            name = "Nix Packages";
            shortcut = "np";
            url = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}";
            featured = true;
          }
          {
            name = "YouTube";
            shortcut = "yt";
            url = "https://www.youtube.com/results?search_query={searchTerms}";
            featured = true;
          }
        ];
      };
    in
    {
      environment = {
        systemPackages = [ self'.packages.brave ];
        etc."brave/policies/managed/policies.json".text = builtins.toJSON policies;
        sessionVariables.BROWSER = "brave";
      };

      xdg.mime.defaultApplications = {
        "text/html" = "brave-browser.desktop";
        "application/xhtml+xml" = "brave-browser.desktop";
        "x-scheme-handler/http" = "brave-browser.desktop";
        "x-scheme-handler/https" = "brave-browser.desktop";
        "x-scheme-handler/about" = "brave-browser.desktop";
      };
    }
  );
}
