{
  flake.modules.nixos.cliTools = { pkgs, ... }: {
    services.locate.enable = true;
    environment.systemPackages = with pkgs; [
      bc
      clinfo
      ffmpeg
      gh
      git
      github-copilot-cli
      htop
      jq
      just
      lazygit
      midi-pianoroll-tui
      ripgrep
      rsync
      strace
      termdown
      tree
      typst
      unzip
      wget
      xdg-ninja
    ];
  };
}
