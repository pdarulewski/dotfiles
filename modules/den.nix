{
  inputs,
  lib,
  ...
}: let
  nixSettings = {
    experimental-features = ["nix-command" "flakes"];
    trusted-users = ["root" "pd"];
  };
in {
  imports = [inputs.den.flakeModule];

  den.schema.user.classes = lib.mkDefault ["homeManager"];

  den.default = {
    nixos.system.stateVersion = "26.05";
    nixos.nix.settings = nixSettings;

    darwin.system.stateVersion = 6;
    darwin.nix.settings = nixSettings;

    homeManager.home.stateVersion = "26.05";
  };
}
