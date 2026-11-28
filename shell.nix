# This file creates a compatibility layer so that `nix-shell` can be used to
# enter the devShells defined by my flake config.
# The devShells definitions can be found in ./modules/flake/devShells.nix
let
  lock = builtins.fromJSON (builtins.readFile ./flake.lock);
  inherit (lock.nodes.${lock.nodes.root.inputs.flake-compat}) locked;
  flake-compat = fetchTarball {
    url =
      locked.url
        or "https://github.com/edolstra/flake-compat/archive/${locked.rev}.tar.gz";
    sha256 = locked.narHash;
  };
in
(import flake-compat { src = ./.; }).shellNix
