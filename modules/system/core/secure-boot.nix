{ ... }: {
  flake.modules.nixos.secure-boot = { ... }: {
    boot.loader = {
      limine = {
        secureBoot.enable = false;
      };
    };
  };
}
