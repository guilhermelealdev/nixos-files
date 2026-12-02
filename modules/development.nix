{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vscodium          # VS Code Open Source build
    jdk21             # Java
    spring-boot-cli   # Spring Boot CLI
    docker            # Docker engine
    mariadb           # MariaDB client tools

    # Rust and Go toolchains
    rustc
    cargo
    rust-analyzer
    go
    nodejs

    # Python 3
    python3           # <--- Aqui garante que é o python3

    # Eclipse IDE for Enterprise Java (base para o Spring Tools)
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
