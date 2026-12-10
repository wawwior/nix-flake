{ self, ... }: {
  flake.aspects.prismlauncher = {
    home = { pkgs, ... }: {
      programs.prismlauncher = {
        enable = true;
        extraPackages = with self.packages.${pkgs.stdenv.hostPlatform.system}; [
          prismlauncher-theme-oreui-dark-emerald
          prismlauncher-icons-oreui
        ];
        settings = {
          ApplicationTheme = "Ore UI - Dark Emerald";
          IconTheme = "Ore UI";
        };
      };
    };
    compat.provides = [
      {
        target = self.aspects.preservation;
        anywhere = true;
        aspect = {
          home = {
            preservation.preserveAt."/persist" = {
              directories = [
                ".local/share/PrismLauncher"
              ];
            };
          };
        };
      }
    ];
  };

}
