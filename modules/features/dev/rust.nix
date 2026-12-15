{ ... }: {

  flake.modules.nixos.rust = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      rustup
      unzip
      gcc
      pkg-config
    ];
  };

  flake.modules.homeManager.rust = { ... }: {
    home = {

      sessionPath = [ "$HOME/.cargo/bin" ];

      sessionVariables = {
        CARGO_HOME = "$HOME/.cargo";
        RUSTUP_HOME = "$HOME/.rustup";
      };
    };
  };

}
