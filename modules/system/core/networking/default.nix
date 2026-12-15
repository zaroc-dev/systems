{ self, ... }: {
  flake.modules.nixos.networking = { pkgs, ... }: {

    imports = with self.modules.nixos; [ vpn ];

    networking.networkmanager.enable = true;

    environment.systemPackages = with pkgs; [
      bind
    ];

    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
