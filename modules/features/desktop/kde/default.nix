{ inputs, ... }: {
  flake.modules.nixos.kde = { pkgs, ... }: {
    services = {
      desktopManager.plasma6.enable = true;
    };

    environment.systemPackages = with pkgs; [
      kdePackages.qtstyleplugin-kvantum
      libsForQt5.qtstyleplugin-kvantum
    ];

    environment.plasma6.excludePackages = with pkgs.kdePackages; [
      elisa
      kate
      khelpcenter
      konsole
      oxygen
    ];
  };
  flake.modules.homeManager.kde =
    { pkgs, lib, ... }:
    {

      imports = [ inputs.plasma-manager.homeModules.plasma-manager ];

      home.packages = [
        (pkgs.reversal-icon-theme.override {
          colorVariants = [ "purple" ];
        })
      ];

      programs.plasma = {
        enable = true;
        overrideConfig = false;

        workspace = {
          lookAndFeel = "org.kde.breezedark.desktop";
          colorScheme = "TokyoNight";
          widgetStyle = "kvantum-dark";
          iconTheme = "Reversal-purple-dark";
          cursorTheme = "Bibata-Modern-Classic";
        };

        # KDE apps keep KWallet, but gnome-keyring stays the Secret Service
        # because it holds Brave's cookie key (--password-store=gnome-libsecret).
        configFile."kwalletrc"."org.freedesktop.secrets"."apiEnabled" = false;

        kwin.virtualDesktops = {
          number = 4;
          rows = 1;
        };

        shortcuts = {
          kwin = {
            "Window Close" = "Meta+Q";
            "Switch One Desktop to the Left" = "Meta+Shift+Left";
            "Switch One Desktop to the Right" = "Meta+Shift+Right";
            "Window One Desktop to the Left" = "Meta+Ctrl+Shift+Left";
            "Window One Desktop to the Right" = "Meta+Ctrl+Shift+Right";
          };

          "services/org.kde.krunner.desktop"."_launch" = [
            "Meta+Space"
            "Alt+Space"
          ];

          plasmashell."clipboard_action" = "Meta+V";
        };

        hotkeys.commands = {
          "launch-kitty" = {
            name = "Launch Kitty";
            key = "Meta+Return";
            command = "kitty";
          };
        };
      };
      xdg.dataFile."plasma/look-and-feel/Tokyo-Night".source = inputs.plasma-tokyo-night;
      xdg.configFile."Kvantum/Kvantum-Tokyo-Night".source = inputs.kvantum-tokyo-night;

      xdg.configFile."Kvantum/kvantum.kvconfig".text = ''
        [General]
        theme=Kvantum-Tokyo-Night
      '';
    };
}
