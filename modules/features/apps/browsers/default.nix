{ self, ... }: {

  flake.modules.nixos.browsers = { pkgs, ... }: {
    imports = with self.modules.nixos; [
      brave
    ];

    environment.systemPackages = with pkgs; [
      google-chrome # for random stuff like docs builds
    ];
  };

  flake.modules.homeManager.browsers = { pkgs, ... }: {

    imports = with self.modules.homeManager; [ firefox ];
  };
}
