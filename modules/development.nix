{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vscodium          # VS Code Open Source build
    jdk21             # Java
    spring-boot-cli   # Spring Boot CLI
    docker            # Docker engine
    mariadb           # MariaDB client tools

    gcc
    rustc
    cargo
    rust-analyzer
    go
    nodejs
    python3

    # Eclipse IDE for Enterprise Java
    eclipses.eclipse-jee
  ];

  # MariaDB server.
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };

  # Docker engine.
  virtualisation.docker.enable = true;
}
