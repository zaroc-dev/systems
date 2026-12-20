{
  config,
  ...
}:

let
  flakeModules = config.flake.modules;
in
{
  hosts.hiyuki = {
    modules = with flakeModules.nixos; [
      home-manager
      shell
      desktop
      theme
      core
      secure-boot
      gaming
      nvidia
      input
      dev
      apps
      windows-boot
      ./_hardware-configuration.nix
    ];
    homeModules = with flakeModules.homeManager; [
      theme
      apps
      dev
      desktop
    ];
  };
}
