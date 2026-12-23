{ inputs, config, ... }:
{
  flake.modules.nixos.homeManager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];
    systemd.services."home-manager-${config.meta.username}".environment.GIO_USE_VFS = "local";
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "bak";
      users.${config.meta.username}.home.stateVersion = "25.11";
    };
  };
}
