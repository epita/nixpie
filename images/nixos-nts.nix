{ config, pkgs, lib, ... }:

{
  imports = [
    ../profiles/graphical
  ];

  netboot.enable = true;
  cri.sddm.title = "Nixos NTS";

  cri.packages = {
    pkgs = {
      nts.enable = true;
    };
  };

  # Use the unrestricted DNS resolver to get AI access
  systemd.network.networks."99-ethernet-default-dhcp".dhcpV4Config = {
    UserClass = "fr.epita.forge.nixpie.unblocked";
  };
}
