{
  description = "ZAROC systems";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    nvim.url = "github:zaroc-dev/nvim";

    nixcord.url = "github:4evy/nixcord/c31aba5b84ed189084dbf4ed1a5ced18d93db139";

    wrappers.url = "github:nix-community/nix-wrapper-modules";

    yuki = {
      url = "github:zaroc-dev/yuki";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    plasma-tokyo-night = {
      url = "github:Jayy-Dev/Plasma-Tokyo-Night/plasma-6";
      flake = false;
    };

    kvantum-tokyo-night = {
      url = "github:0xsch1zo/Kvantum-Tokyo-Night";
      flake = false;
    };
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
