{ ... }: {
  flake.modules.nixos.mouse = { ... }: {
    # pulsefire haste 2 access for openmouse
    services.udev.extraRules = ''
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03f0", ATTRS{idProduct}=="0d97", MODE="0660", TAG+="uaccess"
    '';
  };
}
