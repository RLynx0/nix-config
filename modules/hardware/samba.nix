{ ... }: {
  flake.modules.nixos.samba = { ... }: {
    services.samba = {
      enable = true;
      openFirewall = true;

      settings = {
        global = {
          security = "user";
          workgroup = "WORKGROUP";
          "vfs objects" = "streams_xattr";
        };

        notes-export = {
          "path" = "/home/lynx/AppData/samba/notes-export";
          "browseable" = "yes";
          "read only" = "no";
          "guest ok" = "no";
          "valid users" = "lynx";
          "create mask" = "0644";
          "directory mask" = "0755";
        };
      };
    };
  };
}
