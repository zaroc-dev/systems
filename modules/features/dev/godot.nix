{ ... }: {
  flake.modules.nixos.godot = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      godot # Godot 4 editor (GDScript)
      gdtoolkit_4 # gdformat / gdlint / gdparse
    ];

    # Exported Linux builds are generic binaries that dlopen() these at runtime;
    # make them available through nix-ld so `./mygame.x86_64` just works.
    programs.nix-ld.libraries = with pkgs; [
      libx11
      libxcursor
      libxinerama
      libxext
      libxrandr
      libxrender
      libxi
      libxkbcommon
      wayland
      libdecor
      libGL
      vulkan-loader
      alsa-lib
      libpulseaudio
      fontconfig
      dbus
      udev
    ];
  };

  # Export templates (Linux/Web/Windows/...) where the editor looks for them,
  # so "Project > Export" and `godot --export-release` work out of the box.
  flake.modules.homeManager.godot = { pkgs, ... }: {
    xdg.dataFile."godot/export_templates".source =
      "${pkgs.godot-export-templates-bin}/share/godot/export_templates";
  };
}
