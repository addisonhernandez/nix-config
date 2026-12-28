{
  perSystem =
    { pkgs, ... }:
    {
      packages.caddy-with-plugins = pkgs.caddy.withPlugins {
        plugins = [
          # See: https://wiki.nixos.org/wiki/Caddy#Plug-ins for plugin version tag
          # https://github.com/tailscale/caddy-tailscale/commit/6aee672bb1744f7cf0900449241e36d03613a5ce
          "github.com/tailscale/caddy-tailscale@v0.0.0-20261209051128-6aee672bb174"
        ];
        hash = [ "sha256-xHu3Z9wG+LzsFt4wS391ql2jM8k4vUkCQKcsJ5+IXfw=" ];
      };
    };
}
