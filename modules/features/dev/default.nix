{ self, ... }: {
  flake.modules.nixos.dev = { pkgs, ... }: {
    imports = with self.modules.nixos; [
      docker
      godot
      js
      python
      rust
    ];

    environment.systemPackages = with pkgs; [
      devenv
      jetbrains-toolbox
    ];
  };

  flake.modules.homeManager.dev = { pkgs, ... }: {
    imports = with self.modules.homeManager; [ godot rust ];
  };
}
