{
  swapDevices = [{
    device = "/dev/disk/by-uuid/c9790f61-34e1-4aec-aad6-84875476c7e3";
  }];

  # Compressed memory cache before disk swap
  boot.zswap.enable = true;

  # Don't swap unnecessarily aggressively
  boot.kernel.sysctl = {
    "vm.swappiness" = 20;
  };
}
