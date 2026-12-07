{ config, ... }:
{
  networking = {
    defaultGateway = config.site.servers.gateway;
    nameservers = config.site.servers.dns;
    useDHCP = false;
    enableIPv6 = false;

    firewall = {
      enable = true;
      allowedTCPPorts = [
        22 # ssh
        2022 # et
        80 # http
        443 # https
      ];
    };
  };

  # resolved itself is off (the default), but the systemd initrd builds its own
  # resolved.conf from these settings, so removing them changes the initrd.
  services.resolved.settings.Resolve = {
    DNSSEC = "allow-downgrade";
    LLMNR = "false";
    DNSOverTLS = "opportunistic";
    MulticastDNS = "yes";
    FallbackDNS = config.site.servers.dns;
  };

  # The nodes have one root disk shared with k3s volumes, so nothing may grow unbounded.
  # Old generations and dead store paths otherwise pile up (abaddon's store reached ~41G).
  # 14 days still leaves a rollback window.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };

  # Alloy already ships container and journal logs to Loki, so a large local journal is a
  # duplicate (it had grown to ~4G).
  services.journald.extraConfig = ''
    SystemMaxUse=500M
  '';

  services.eternal-terminal.enable = true;

  # A switch run from an `et` session must not stop the server carrying that
  # session. The session drops, the switch's output pipe breaks, and
  # switch-to-configuration panics (exit 101) part way through, leaving units such
  # as k3s stopped. The new etserver is picked up on the next reboot, or by hand
  # with `systemctl restart eternal-terminal` from a plain ssh session.
  systemd.services.eternal-terminal.restartIfChanged = false;
}
