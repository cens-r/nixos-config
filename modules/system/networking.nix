{ lib, config, ... }: {
  config = lib.mkIf (!config.system.isWSL) {
    networking = {
      networkmanager.enable = true;
      nftables.enable = true;
      firewall = {
        enable = true;
        trustedInterfaces = [ config.services.tailscale.interfaceName ];
        allowedUDPPorts = [ config.services.tailscale.port ];
      };
    };

    services.tailscale = {
      enable = true;
    };

    systemd = {
      services.tailscaled.serviceConfig.Environment = [
        "TS_DEBUG_FIREWALL_MODE=nftables"
      ];
      network.wait-online.enable = false;
    };

    boot.initrd.systemd.network.wait-online.enable = false;
  };
}
