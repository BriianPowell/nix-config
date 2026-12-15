{ config, ... }:
{
  # Package, helper scripts, firewall base, node flags and the join token: modules/server/k3s-node.nix.
  k3sNode.tokenSecret = ../../secrets/passwords/k3s/token.age;

  # Standby for the floating ingress address (site.ingressVip); sheol has the higher priority.
  k3sNode.vip = {
    interface = "enp0s31f6";
    priority = 100;
  };

  services.k3s = {
    role = "agent";
    serverAddr = "https://${config.site.hosts.sheol.ip}:6443";
  };
}
