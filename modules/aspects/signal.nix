{ self, ... }: {
  flake.aspects.signal = {
    home = { pkgs, ... }: {
      home.packages = [
        pkgs.signal-desktop
      ];
    };
    compat.provides = [
      {
        target = self.aspects.preservation;
        anywhere = true;
        aspect = {
          home = {
            preservation.preserveAt."/persist" = {
              directories = [
                ".config/Signal"
              ];
            };
          };
        };
      }
    ];
  };
}
