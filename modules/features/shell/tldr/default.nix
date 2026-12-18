{ inputs, moduleWithSystem, ... }: {

  flake.modules.nixos.tealdeer = moduleWithSystem (
    { self', ... }: {
      environment.systemPackages = [
        self'.packages.tealdeer
      ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.tealdeer = inputs.wrappers.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.tealdeer;

      constructFiles.config = {
        format = "toml";
        relPath = "tealdeer/config.toml";
        value = {
          updates = {
            auto_update = true;
            auto_update_interval_hours = 168; # 7 days
          };
        };
      };

      env.TEALDEER_CONFIG_DIR = "${placeholder "out"}/tealdeer";
    };
  };
}
