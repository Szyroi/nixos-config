{
  pkgs,
  lib,
  username,
  ...
}: {
  home-manager.users.${username}.imports = [
    ../modules/home-manager/desktop/hyprland/desktop.nix
  ];

  environment.systemPackages = with pkgs; [
    liquidctl
    lm_sensors
  ];

  hardware.cpu.amd.updateMicrocode = true;
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    modesetting.enable = true;
    nvidiaSettings = true;
    open = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
  };

  boot = {
    loader = {
      systemd-boot = {
        enable = lib.mkForce false;
        consoleMode = "max";
      };

      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot";
      };
    };

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };
  };

  environment.sessionVariables = {
    # NVIDIA / Wayland
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
  };

  services.auto-epp = {
    enable = true;
    settings = {
      Settings = {
        epp_state_for_AC = "balance_performance";
        epp_state_for_BAT = "balance_power";
      };
    };
  };
}
