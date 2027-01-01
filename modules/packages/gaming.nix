{
  flake.modules.nixos.gaming = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      azahar
      bottles
      dolphin-emu
      gopher64
      lutris
      prismlauncher
      protonup-ng
      unofficial-homestuck-collection
    ];

    hardware.xpadneo.enable = true;

    programs.gamemode.enable = true;
    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
      protontricks.enable = true;
    };

    services.udev.packages = with pkgs; [
      game-devices-udev-rules
    ];
  };
}
