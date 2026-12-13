{ pkgs, ... }: {
  home.packages = with pkgs; [
    bootdev-cli
    calibre
    go
    helix
    librewolf
    xxd
  ];
}
