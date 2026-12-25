{ config, lib, pkgs, ... }:
{
  services.immich = {
    enable = true;
    machine-learning.enable = false;
    settings = {
      logging = {
        enabled = true;
        level = "warn";
      };
      image = {
        extractEmbedded = true;
      };
    };
  };

  services.caddy = {
    enable = true;
    virtualHosts."http://pictures.treeman" = {
      # TODO: make this definitionally the same as the wireguard address
      listenAddresses = [ "10.67.67.3" ];
      extraConfig = ''
          reverse_proxy http://localhost:2283
      '';
    };
  };
}
