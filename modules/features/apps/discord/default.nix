{ moduleWithSystem, ... }: {
  flake.modules.nixos.discord = moduleWithSystem (
    { inputs', ... }: {
      environment.systemPackages = [ inputs'.nixcord.packages.discord-phoenix-stable ];
    }
  );
}
