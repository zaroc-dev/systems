# Secure Boot with Limine

On the host `hiyuki` you have the option to enable and configure secure-boot.

Out of the Box, or not `hiyuki` sets secure-boot to false in ../modules/system/core/secure-boot.nix

> [!WARNING]
> If it's set to `true` your system won't build unless in setup-mode

```nix
{ ... }: {
  flake.modules.nixos.secure-boot = { ... }: {
    boot.loader = {
      limine = {
        secureBoot.enable = false;
      };
    };
  };
}
```

First of all enable setup mode in your BIOS for secure-boot.

```sh
systemctl reboot --firmware-setup
```

Check if you're in the Setup Mode for your BIOS

```sh
❯ sudo sbctl status


Installed:	✗ sbctl is not installed
Setup Mode:	✗ Enabled
Secure Boot:	✗ Disabled
Vendor Keys:	none
```

Create Keys

```sh
❯ sudo sbctl create-keys
Created Owner UUID <something>
✓
Secure boot keys created!
```

Enroll Microsoft Keys

```sh
❯ sudo sbctl enroll-keys --microsoft --firmware-builtin
Enrolling keys to EFI variables...
With vendor keys from microsoft...
With vendor certificates built into the firmware...✓
Enrolled keys to the EFI variables!
```

> [!caution]
> Do not use `--firmware-builtin` with ASUS and Gigabyte Motherboards

After enrolling keys in the setup mode finally:

```nix
secureBoot.enable = false;
```

Then rebuild the system

```sh
nixos-rebuild switch --flake ~/systems#hiyuki
# or simply
nrs
```

Then Reboot into Firmware Setup

```sh
sudo systemctl reboot --firmware-setup
```

Now enable Secure Boot in your BIOS.

Recheck if everything worked

```sh
❯ sbctl status
Installed:	✓ sbctl is installed
Owner GUID:	<something>
Setup Mode:	✓ Disabled
Secure Boot:	✓ Enabled
Vendor Keys:	microsoft
```

> Stonks

> Credits to the well-written CachyOS docs
