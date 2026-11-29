{ self, ... }: {
  flake.aspects.bottles = {
    home = { pkgs, ... }: {
      home.packages = with pkgs; [
        (bottles.override {
          removeWarningPopup = true;
        })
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
                ".local/share/bottles"
              ];
            };
          };
        };
      }
    ];
  };
}
