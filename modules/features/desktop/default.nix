{ self, ... }: {
  flake.modules.nixos.desktop = { pkgs, lib, ... }: {
    imports = with self.modules.nixos; [
      avatar
      sddm
      kitty
      niri
      kde
    ];

    services = {
      flatpak.enable = true;
      gvfs.enable = true;
      gnome.gnome-keyring.enable = true;
    };

    security.pam.services.sddm.enableGnomeKeyring = true;

    xdg.mime.defaultApplications = {
      "inode/directory" = "org.gnome.Nautilus.desktop";
      "application/pdf" = "org.gnome.Papers.desktop";
      "image/*" = "org.gnome.Loupe.desktop";
      "application/zip" = "org.gnome.FileRoller.desktop";
      "application/x-7z-compressed" = "org.gnome.FileRoller.desktop";
      "application/x-compressed-tar" = "org.gnome.FileRoller.desktop";
      "application/x-tar" = "org.gnome.FileRoller.desktop";
      "application/vnd.rar" = "org.gnome.FileRoller.desktop";
    };

    systemd.services.flatpak-repo = {
      wantedBy = [ "multi-user.target" ];
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      path = [ pkgs.flatpak ];
      script = ''
        flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
      '';
    };

    services.displayManager.defaultSession = lib.mkForce "plasma";

    environment.systemPackages = with pkgs; [
      nautilus
      loupe
      papers
      file-roller
      gnome-calculator
      gnome-system-monitor
      gnome-calendar
      gnome-software
      wl-clipboard
    ];
  };

  flake.modules.homeManager.desktop = { ... }: {
    imports = with self.modules.homeManager; [ kde ];
  };
}
