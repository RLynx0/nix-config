
{
  flake.modules.nixos.embedded-programming = { pkgs, ... }: {
    users.groups.plugdev = {};

    services.udev.packages = with pkgs; [
      probe-rs-tools
    ];
  };
}
