{ moduleWithSystem, ... }: {
  flake.modules.nixos.webapps = moduleWithSystem (
    { self', ... }:
    { pkgs, lib, ... }:
    let
      brave = lib.getExe' self'.packages.brave "brave";

      mkWebapp =
        {
          id,
          name,
          url,
          host,
        }:
        pkgs.makeDesktopItem {
          name = "webapp-${id}";
          desktopName = name;
          exec = "${brave} --app=${url}";
          icon = ../../../../assets/icons/apps + "/${id}.png";
          categories = [ "Network" ];
          startupWMClass = "brave-${host}__-Default";
        };

      webapps = [
        {
          id = "youtube";
          name = "YouTube";
          url = "https://www.youtube.com/";
          host = "www.youtube.com";
        }
        {
          id = "twitch";
          name = "Twitch";
          url = "https://www.twitch.tv/";
          host = "www.twitch.tv";
        }
        {
          id = "github";
          name = "GitHub";
          url = "https://github.com/";
          host = "github.com";
        }
        {
          id = "google-calendar";
          name = "Google Calendar";
          url = "https://calendar.google.com/";
          host = "calendar.google.com";
        }
      ];
    in
    {
      environment.systemPackages = map mkWebapp webapps;
    }
  );
}
