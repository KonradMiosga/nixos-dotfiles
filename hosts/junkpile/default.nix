{ pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./hardware.nix
  ];

  home-manager.users.copperplate.imports = [
    ./packages.nix
  ];

  networking.hostName = "junkpile";

  # Noctalia uses UPower to display batteries exposed by input devices.
  services.upower.enable = true;

  hardware.logitech.wireless.enable = true;
  programs.solaar.enable = true;

  programs.steam.enable = true;

  environment.systemPackages = [
    pkgs.xwayland-satellite
  ];
}
