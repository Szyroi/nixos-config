{pkgs, ...}: {
  hardware.steam-hardware.enable = true;

  programs.steam = {
    enable = true;

    protontricks.enable = true;

    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;

    package = pkgs.millennium-steam;
    extraPackages = with pkgs; [
      mangohud
      gamescope
    ];

    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };

  programs.gamemode = {
    enable = true;
    enableRenice = true;
  };

  programs.gamescope = {
    enable = true;
    enableWsi = true;
    capSysNice = true;
  };

  environment.systemPackages = with pkgs; [
    vulkan-tools
    nvtopPackages.nvidia
    mangohud
    mangojuice
    gamemode
    gamescope
    protontricks
  ];
}
