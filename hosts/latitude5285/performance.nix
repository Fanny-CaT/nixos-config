{ config, pkgs, ... }:

{
  # Zen kernel (already set in configuration.nix — best for desktop/gaming)
  # Chaotic-nyx x86_64_v3 optimized package overlay (i5-7300U supports AVX2)
  chaotic.nyx.overlay.enable = true;

  # Intel CPU microcode updates
  hardware.cpu.intel.updateMicrocode = true;

  # CPU frequency scaling — schedutil balances perf + battery well on mobile
  powerManagement.cpuFreqGovernor = "schedutil";

  # auto-cpufreq: smarter governor switching based on load + AC/battery state
  services.auto-cpufreq = {
    enable = true;
    settings = {
      battery = {
        governor = "powersave";
        turbo = "auto";
      };
      charger = {
        governor = "performance";
        turbo = "auto";
      };
    };
  };

  # zram: compressed RAM swap — critical on a 8GB ultrabook, nearly eliminates thrashing
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;   # up to 4GB compressed swap in RAM
  };

  # OOM killer — kills hungry processes before the kernel freezes everything
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;   # act at 5% free RAM
    freeSwapThreshold = 10;
  };

  # IRQ balancing across cores
  services.irqbalance.enable = true;

  # Gamemode: boosts CPU/GPU when a game requests it (Minecraft, etc.)
  programs.gamemode = {
    enable = true;
    settings = {
      general = {
        renice = 10;
        softrealtime = "auto";
        ioprio = 0;
      };
      cpu = {
        park_cores = "no";
        pin_cores = "yes";
      };
      gpu = {
        apply_gpu_optimisations = "accept-responsibility";
        gpu_device = 0;
        amd_performance_level = "auto";   # no-op on Intel, harmless
      };
    };
  };

  # Kernel parameters for desktop responsiveness
  boot.kernelParams = [
    "mitigations=auto"          # keep Spectre/Meltdown mitigations (safer than off)
    "nowatchdog"                # disable watchdog — saves ~1% CPU on low-power chips
    "nohz_full=1-3"             # tickless on cores 1-3 (core 0 handles IRQs)
    "rcu_nocbs=1-3"
    "transparent_hugepage=madvise"
  ];

  # Sysctl tweaks — networking + VM responsiveness
  boot.kernel.sysctl = {
    # VM
    "vm.swappiness" = 10;               # prefer RAM, only swap when necessary
    "vm.vfs_cache_pressure" = 50;       # keep dentries/inodes in cache longer
    "vm.dirty_ratio" = 10;
    "vm.dirty_background_ratio" = 5;

    # Network (good for web + multiplayer)
    "net.core.rmem_max" = 16777216;
    "net.core.wmem_max" = 16777216;
    "net.ipv4.tcp_fastopen" = 3;
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "cake";

    # Inotify (needed for dev tools / file watchers)
    "fs.inotify.max_user_watches" = 524288;
  };

  # Enable BBR + CAKE (needs kernel module)
  boot.kernelModules = [ "tcp_bbr" ];

  # Nix build performance
  nix.settings = {
    max-jobs = "auto";
    cores = 0;           # use all cores for builds
    system-features = [ "nixos-test" "benchmark" "big-parallel" "kvm" ];
  };

  # Intel VA-API hardware video decode — saves CPU on video playback
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
    VDPAU_DRIVER = "va_gl";
  };
}
