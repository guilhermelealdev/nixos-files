{ config, pkgs, ... }:

let
  nvidiaPkg = config.hardware.nvidia.package;
in
{
  services.xserver.videoDrivers = [ "nvidia" ];
  services.xserver.deviceSection = ''
    Option "Coolbits" "28"
  '';

  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    powerManagement.enable = false;
    nvidiaPersistenced = true;
    nvidiaSettings = true;
  };

  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-limit-free-buffer-pool-in-wayland-compositors.json".text =
    ''
      {
        "rules": [
          {
            "pattern": { "feature": "procname", "matches": "niri" },
            "profile": "Limit Free Buffer Pool On Wayland Compositors"
          }
        ],
        "profiles": [
          {
            "name": "Limit Free Buffer Pool On Wayland Compositors",
            "settings": [
              { "key": "GLVidHeapReuseRatio", "value": 0 }
            ]
          }
        ]
      }
    '';

  home-manager.users.solverv = { pkgs, ... }: {
    home.sessionVariables.LIBVA_DRIVER_NAME = "nvidia";

    systemd.user.services.nvidia-overclock = {
      Unit = {
        Description = "Apply NVIDIA Overclock";
        After = [ "graphical-session.target" ];
        PartOf = [ "graphical-session.target" ];
      };
      Install = {
        WantedBy = [ "graphical-session.target" ];
      };
      Service = {
        Type = "oneshot";
        Environment = "DISPLAY=:0";
        ExecStart = "${nvidiaPkg.settings}/bin/nvidia-settings -a '[gpu:0]/GPUGraphicsClockOffsetAllPerformanceLevels=50' -a '[gpu:0]/GPUMemoryTransferRateOffsetAllPerformanceLevels=100'";
      };
    };
  };
}
