{
  config,
  pkgs,
  lib,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    vscodium
    jdk21
    spring-boot-cli
    docker
    mariadb

    gcc
    rustc
    cargo
    rust-analyzer
    go
    nodejs

    statix
    nixfmt

    eclipses.eclipse-jee

    postman
  ];

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
    openssl
    glibc
  ];

  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };

  virtualisation.docker.enable = true;

  systemd.services.docker.wantedBy = lib.mkForce [ ];
  systemd.services.mysql.wantedBy = lib.mkForce [ ];
}
