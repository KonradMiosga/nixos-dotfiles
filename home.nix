{ inputs, ... }: {
  imports = [
    inputs.luciole.homeModules.default
    ./modules/home/core.nix
    ./modules/home/cursor.nix
    ./modules/home/git.nix
    ./modules/home/neovim.nix
    ./modules/home/packages.nix
    ./modules/home/shell.nix
    ./modules/home/ssh.nix
    ./modules/home/tmux-sessionizer.nix
    ./modules/home/xdg-config.nix
    ./modules/home/yazi.nix
    ./modules/home/zathura.nix
  ];

  programs.luciole.enable = true;
}
