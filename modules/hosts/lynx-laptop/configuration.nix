{ inputs, config, ... }:
{
  flake.nixosConfigurations.lynx-laptop = inputs.nixpkgs.lib.nixosSystem {
    modules = [ config.flake.modules.nixos.hostLynxLaptop ];
    specialArgs = { inherit inputs; };
  };

  flake.modules.nixos.hostLynxLaptop = {
    imports = with config.flake.modules.nixos; [
      amdGpu
      apps
      base
      bluetooth
      cava
      cliTools
      creative
      desktop
      egpu
      embedded-programming
      gaming
      helix
      hostLynxLaptopHardware
      kitty
      lsps
      printing
      samba
      shell
      zellij
    ];

    networking.hostName = "lynx-laptop";
    system.stateVersion = "26.05";
    system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
  };
}
