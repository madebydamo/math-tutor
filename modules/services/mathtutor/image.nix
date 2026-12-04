# The Mathe-Trainer image, built with nix2container (Neo's pin, the module
# argument) from the plugin's own nixpkgs inputs, like the flake package. Its
# name is the copy's app container name, so every copy has its own Docker
# repository. Both containers run it: Neo loads it once, copies a new one before
# a switch stops them and removes old tags.
{inputs, ...}: {
  neoPlugin.modules.mathtutor-image = {
    config,
    lib,
    pkgs,
    plugin,
    nix2container,
    ...
  }: let
    name = plugin.name "mathtutor";
    cfg = config.neo.services.${name};
    inherit
      (import ../../packages/_image.nix {
        inherit inputs lib nix2container name;
        inherit (pkgs.stdenv.hostPlatform) system;
      })
      image
      ;
  in {
    config = lib.mkIf cfg.enabled {
      neo.core.containerImages = {
        ${name} = image;
        "${name}-agent" = image;
      };
    };
  };
}
