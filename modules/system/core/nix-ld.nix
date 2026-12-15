{ moduleWithSystem, ... }: {
  flake.modules.nixos.nix-ld = moduleWithSystem (
    { pkgs, ... }: {
      programs.nix-ld = {
        enable = true;
        libraries = with pkgs; [
          stdenv.cc.cc.lib
          util-linux
          zlib
          libusb1
          openssl
        ];
      };
    }
  );
}
