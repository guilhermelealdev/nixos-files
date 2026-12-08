{ config, pkgs, ... }:

let
  graphiteGrub = pkgs.fetchFromGitHub {
    owner = "vinceliuice";
    repo = "Graphite-gtk-theme";
    rev = "364173f47407164948788e4abb5e2eb46600f71a";
    sha256 = "sha256-j9T66mQfLij1OMBSnlwVM4t1mL2wigUKQ6yqdSRlaCA=";
  };

  graphiteGrubTheme = pkgs.runCommand "graphite-grub-theme" { } ''
    mkdir -p $out
    cp -r ${graphiteGrub}/other/grub2/assets $out/
    cp -r ${graphiteGrub}/other/grub2/backgrounds $out/
    cp -r ${graphiteGrub}/other/grub2/common $out/
    cp ${graphiteGrub}/other/grub2/config/theme-1080p.txt $out/theme.txt
  '';
in
{
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    configurationLimit = 10;
    theme = "${graphiteGrubTheme}";
  };

  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 1;
}
