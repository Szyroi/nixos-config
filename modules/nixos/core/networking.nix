{...}: {
  services = {
    samba-wsdd.enable = true;

    avahi = {
      enable = true;
      nssmdns4 = true;
      settings = {
        publish = {
          publish-addresses = true;
          publish-workstation = true;
          disable-publishing = false;
        };
      };
    };

    openvpn.servers = {
      hbrsVpn = {
        config = "/etc/nixos/vpn/client.ovpn";
        autoStart = false;
      };
    };
  };

  networking = {
    networkmanager = {
      enable = true;
      wifi.backend = "wpa_supplicant";
    };

    useDHCP = false;
    interfaces.eno1.useDHCP = false;
    firewall = {
      enable = true;

      allowedTCPPorts = [
        22
        80
        443
      ];
      allowedUDPPorts = [
        53
        5353
        24727
      ];
    };
  };
}
