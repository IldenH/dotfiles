_: {
  services.scx-loader = {
    enable = true;
    config.default_sched = "scx_bpfland";
  };

  zramSwap.enable = true;

  boot.kernel.sysctl = {
    "vm.swappiness" = 100;
    "vm.vfs_cache_pressure" = 50;
    "vm.page-cluster" = 0;
    "net.core.default_qdisc" = "cake";
    "net.ipv4.tcp_congestion_control" = "bbr";
  };
}
