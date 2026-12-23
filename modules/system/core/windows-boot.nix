{ ... }: {
  flake.modules.nixos.windows-boot =
    { pkgs, ... }:
    let
      unit = "reboot-to-windows";

      boot-windows = pkgs.writeShellApplication {
        name = "boot-windows";
        text = ''
          exec systemctl start --no-block ${unit}.service
        '';
      };

      desktopItem = pkgs.makeDesktopItem {
        name = "boot-windows";
        desktopName = "Boot Windows";
        comment = "Reboot into Windows once";
        exec = "boot-windows";
        icon = "system-reboot";
        categories = [ "System" ];
      };
    in
    {
      boot.loader.limine.extraEntries = ''
        /Windows
          protocol: efi
          path: guid(8ce0fc6f-50da-4b33-9734-97cdfca0a11e):/EFI/Microsoft/Boot/bootmgfw.efi
      '';

      systemd.services.${unit} = {
        description = "Reboot into Windows Boot Manager once";
        path = [
          pkgs.efibootmgr
          pkgs.gawk
        ];
        serviceConfig.Type = "oneshot";
        script = ''
          entry=$(efibootmgr | awk '/Windows Boot Manager/ { sub(/^Boot/, "", $1); sub(/\*$/, "", $1); print $1; exit }')
          if [ -z "$entry" ]; then
            echo "Windows Boot Manager firmware entry not found" >&2
            exit 1
          fi
          efibootmgr --bootnext "$entry"
          systemctl reboot
        '';
      };

      security.polkit.extraConfig = ''
        polkit.addRule(function(action, subject) {
          if (action.id == "org.freedesktop.systemd1.manage-units" &&
              action.lookup("unit") == "${unit}.service" &&
              action.lookup("verb") == "start" &&
              subject.local && subject.active) {
            return polkit.Result.YES;
          }
        });
      '';

      environment.systemPackages = [
        boot-windows
        desktopItem
      ];
    };
}
