{ config, pkgs, ... }: {
  boot.supportedFilesystems = [ "zfs" ];
  # boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;
  boot.kernelParams = [ "nohibernate" ];

  # Root is ext4 on LUKS; ZFS only holds the data pool below. forceImportRoot only affects
  # root pools (a forced `zpool import -f` at early boot), so false is the safe, future
  # default and changes nothing here.
  boot.zfs.forceImportRoot = false;

  # Key for the encrypted pool, decrypted by agenix during activation (before the pool is
  # imported) to config.age.secrets."passwords/zfs/moriyya".path. The pool's keylocation
  # points there: `zfs set keylocation=file://<that path> moriyya`, set by hand after
  # `zfs load-key -n` confirms the key. The key also lives in 1Password as the backup.
  age.secrets."passwords/zfs/moriyya" = {
    file = ../../secrets/passwords/zfs/moriyya.age;
    owner = "root";
    mode = "0400";
  };

  # Prompt to Import Encrypted Zpool at boot
  boot.zfs.extraPools = [ "moriyya" ];

  # Hold k3s until the data pool is imported and its datasets are mounted. Without this k3s
  # can start on an empty /mnt/moriyya (failed or still-waiting import) and the media apps'
  # hostPath mounts would write to the root filesystem instead.
  systemd.services.k3s = {
    requires = [ "zfs-import-moriyya.service" ];
    after = [
      "zfs-import-moriyya.service"
      "zfs-mount.service"
    ];
  };

  services.zfs.trim.enable = true;
  services.zfs.autoScrub.enable = true;

  services.sanoid = {
    enable = true;
    templates.production = {
      frequently = 0;
      hourly = 36;
      daily = 30;
      monthly = 3;
      yearly = 0;
      autoprune = true;
      autosnap = true;
    };

    # No snapshots of image layers: containerd's zfs snapshotter creates ~1500 datasets that
    # k3s can re-pull, and snapshotting them made each hourly run take ~40 minutes (110k+
    # snapshots) for no recovery value.
    templates.ignore = {
      autosnap = false;
      autoprune = false;
    };

    datasets.moriyya = {
      useTemplate = [ "production" ];
      recursive = true;
      processChildrenOnly = true;
    };

    # A more specific section overrides the recursive parent for this subtree.
    datasets."moriyya/containerd" = {
      useTemplate = [ "ignore" ];
      recursive = true;
    };
  };
}
