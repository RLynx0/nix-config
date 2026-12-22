{ config, ... }:
{
  flake.modules.nixos.shell = {
    programs.fish.enable = true;
    home-manager.sharedModules = [ config.flake.modules.homeManager.shell ];
  };
  flake.modules.homeManager.shell =
    { ... }:
    {
      programs.fish = {
        enable = true;
        shellAliases = {
          helix = "hx";
          icat = "kitty +kitten icat";
          updatedb = /* fish */ ''
            sudo updatedb --verbose \
            | awk -l time -v c="$(tput cols)" '
              { n++ }
              gettimeofday() - l > 0.03 {
                l = gettimeofday()
                gsub(/[^\x00-\x7F]/, "?")
                rem = substr($0, c-3, 1)
                printf "\r\033[K%s", substr($0, 0, c-3)
                if (rem) printf "..."
              }
              END { printf "\r\033[K%d Files\n", n }' '';
        };
        functions = {
          fish_greeting = /* fish */ ''
            if command -vq souls.sh
                souls.sh -t darklynx m | awk '
                    BEGIN { print "" }
                    { print "  " $0 }
                    END { print "" }'
            else if command -vq neofetch
                echo
                neofetch | neofetch | grep --color=never -oxE '^.+$'
            end
          '';
          starship_transient_prompt_func = /* fish */ ''
            starship module character
          '';
        };
      };
      stylix.targets.fish.enable = false;
    };
}
