{ config, pkgs, ... }:

{
  imports = [
    ../profiles/graphical
  ];

  netboot.enable = true;
  cri.sddm.title = "NixOS PIE";

  environment.systemPackages = with pkgs; [
    spot-lre
    tina
  ];

  cri.packages.pythonPackages.nixosPieCustom = p: with p; [
    networkx
    #osmnx # FIXME: build failure as of 2026-08-26
  ];

  cri.packages = {
    pkgs = {
      cpp.enable = true;
      dev.enable = true;
      devFunctional.enable = true;
      java.enable = true;
      js.enable = true;
      podman.enable = true;
      prpa.enable = true;
      prolog.enable = true;
      python.enable = true;
      spider.enable = true;
      sql.enable = true;
      thl.enable = true;
      tiger.enable = true;
    };
  };

  cri.nswrappers.enable = true;
}
