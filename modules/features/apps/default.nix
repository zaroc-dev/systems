{ self, ... }: {
  flake.modules.nixos.apps = { pkgs, ... }: {
    imports = with self.modules.nixos; [
      discord
      spotify
      matlab
      browsers
      webapps
    ];

    environment.systemPackages = with pkgs; [
      obsidian
      t3code
    ];
  };

  flake.modules.homeManager.apps = { ... }: {
    imports = with self.modules.homeManager; [
      zed
      vscode
      browsers
    ];
  };
}
