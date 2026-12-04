# The Mathe-Trainer image as flake packages (nix build .#mathtutor-image). On a
# server the NixOS module builds the same image under the copy's own name
# (modules/services/mathtutor/image.nix, neo.core.containerImages).
# nix2container is Neo's pin (the perSystem argument from flakeModules.plugin).
{inputs, ...}: {
  perSystem = {
    system,
    lib,
    nix2container,
    ...
  }: let
    built = import ./_image.nix {
      inherit inputs system lib nix2container;
      name = "mathtutor";
    };
  in {
    packages = {
      mathtutor-python = built.python;
      mathtutor-image = built.image;
    };
  };
}
