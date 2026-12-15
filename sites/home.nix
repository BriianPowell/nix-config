# My home network. A fork replaces this file (or adds its own next to it) and
# imports it from its hosts.
_: {
  site = {
    servers = {
      gateway = "10.0.2.1";
      dns = [ "10.0.2.1" ];
    };

    hosts = {
      sheol.ip = "10.0.2.10";
      abaddon.ip = "10.0.2.11";
    };

    # Floating ingress address shared by both nodes. Reserve it on the UDM (outside the DHCP range).
    ingressVip = "10.0.2.12";

    initrdAuthorizedKeys = [ (import ../secrets/keys.nix).nixosAdmin ];
  };
}
