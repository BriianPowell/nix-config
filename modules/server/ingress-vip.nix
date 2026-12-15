#
# A floating address for the ingress (Traefik) so the router forwards to one stable IP that follows
# whichever node is healthy. Off unless the site file sets `site.ingressVip`. Each host sets
# `k3sNode.vip.interface` (the NIC that carries its node IP) and may set a priority (highest wins).
#
# The health check asks Traefik for a real route through the node's own :443 and wants the HSTS header
# the entrypoint middleware adds. A Traefik that is up but has no routers (plugin failed to load) has
# no such header, so the address moves to the other node. It does not care whether a backend app is up.
# https://keepalived.readthedocs.io/en/latest/configuration_synopsis.html
#
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.k3sNode.vip;
  vip = config.site.ingressVip;
  self = config.networking.hostName;
  peers = lib.mapAttrsToList (_: h: h.ip) (lib.filterAttrs (n: _: n != self) config.site.hosts);
  check = pkgs.writeShellScript "ingress-vip-check" ''
    ${pkgs.curl}/bin/curl -sk -m 3 -D - -o /dev/null \
      --resolve ${cfg.checkHost}:443:${config.k3sNode.ip} https://${cfg.checkHost}/ \
      | ${pkgs.gnugrep}/bin/grep -qi '^strict-transport-security'
  '';
in
{
  options.k3sNode.vip = {
    interface = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "enp6s0";
      description = "The NIC that carries this node's IP; the floating address is added to it.";
    };
    priority = lib.mkOption {
      type = lib.types.int;
      default = 100;
      description = "VRRP priority. The healthy node with the highest number holds the address.";
    };
    checkHost = lib.mkOption {
      type = lib.types.str;
      default = "auth.powell.place";
      description = "A hostname with a stable Traefik route, requested by the health check.";
    };
  };

  config = lib.mkIf (vip != null) {
    assertions = [
      {
        assertion = cfg.interface != null;
        message = "k3sNode.vip.interface must be set when site.ingressVip is set.";
      }
    ];

    services.keepalived = {
      enable = true;
      # Unicast to the other node, so nothing depends on multicast across the switch or the router.
      vrrpScripts.ingress = {
        script = "${check}";
        interval = 3;
        timeout = 5;
        fall = 3;
        rise = 2;
        user = "keepalived_script";
      };
      vrrpInstances.ingress = {
        inherit (cfg) interface priority;
        state = "BACKUP";
        virtualRouterId = 51;
        unicastSrcIp = config.k3sNode.ip;
        unicastPeers = peers;
        virtualIps = [ { addr = "${vip}/32"; } ];
        trackScripts = [ "ingress" ];
        # Wait before taking the address back after a recovery, so a flapping node does not bounce it.
        extraConfig = "preempt_delay 60";
      };
      enableScriptSecurity = true;
    };

    users.users.keepalived_script = {
      isSystemUser = true;
      group = "keepalived_script";
    };
    users.groups.keepalived_script = { };
  };
}
