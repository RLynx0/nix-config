{
  flake.modules.nixos.creative =
    {
      inputs,
      pkgs,
      config,
      ...
    }:
    {
      environment.systemPackages =
        let
          pkgs-stable = inputs.nixpkgs-stable.legacyPackages.${pkgs.system};
        in
        with pkgs;
        [
          # Use PipeWire's JACK implementation, like `pw-jack ardour9`
          (symlinkJoin {
            name = "ardour-pw-jack";
            paths = [ ardour ];
            nativeBuildInputs = [ makeWrapper ];
            postBuild = ''
              for bin in $out/bin/*; do
                wrapProgram "$bin" --prefix LD_LIBRARY_PATH : ${config.services.pipewire.package.jack}/lib
              done
            '';
          })
          audacity
          bitwig-studio6
          godot
          inkscape
          krita
          musescore

          # Audio plugins
          calf
          dragonfly-reverb
          helm
          lsp-plugins
          mda_lv2

          # Stable
          pkgs-stable.blender
        ];
    };
}
