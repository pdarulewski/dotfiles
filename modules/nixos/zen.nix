{...}: {
  den.aspects.zen.nixos = {pkgs, ...}: let
    # 1.26t#1795968426
    zen = builtins.getFlake "github:0xc000022070/zen-browser-flake/ed08e41d9a627fa6cf1152533ce68bc396a9b984";
  in {
    environment.systemPackages = [
      zen.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    xdg.mime.defaultApplications = {
      "text/html" = "zen-beta.desktop";
      "x-scheme-handler/http" = "zen-beta.desktop";
      "x-scheme-handler/https" = "zen-beta.desktop";
      "x-scheme-handler/about" = "zen-beta.desktop";
      "x-scheme-handler/unknown" = "zen-beta.desktop";
    };

    environment.sessionVariables.BROWSER = "zen";
  };
}
