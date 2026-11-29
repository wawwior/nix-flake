{
  flake.aspects.bottles = {
    home = { pkgs, ... }: {
      home.packages = with pkgs; [
        bottles
      ];
    };
  };
}
