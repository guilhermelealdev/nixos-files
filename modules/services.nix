{ config, pkgs, ... }:

{
  # Automatic garbage collection with both time and generation limits.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d --delete-generations +5";
  };

  # sched-ext CPU scheduler, configured for maximum performance.
  services.scx-loader = {
    enable = true;
    config = {
      default_sched = "scx_bpfland";
      default_mode = "Gaming";  # Equivalent to -m performance for bpfland
    };
  };

  # Flatpak support (system-wide).
  services.flatpak.enable = true;

  # Add the Flathub remote declaratively at boot for all users.
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
  };
}
