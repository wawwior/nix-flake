{ lib, ... }: {
  perSystem =
    { pkgs, ... }:
    let
      mkIconsPackage =
        {
          name,
          path,
          license,
        }:
        pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
          pname = "prismlauncher-icons-${name}";
          version = "2026-10-20_1792521461";

          src = pkgs.fetchFromGitHub {
            owner = "PrismLauncher";
            repo = "Themes";
            tag = finalAttrs.version;
            hash = "sha256-38UKMIfjskR1E6KAe1IEQyyJVZGJ+QKmq93hxOSG3BE=";
          };

          installPhase = ''
            runHook preInstall

            mkdir -p $out/share/PrismLauncher/iconthemes/${lib.escapeShellArg path}
            cp -r icons/${lib.escapeShellArg path}/* $out/share/PrismLauncher/iconthemes/${lib.escapeShellArg path}

            runHook postIntall
          '';

          meta = {
            inherit license;
            description = "PrismLauncher Icons \"${path}\"";
            homepage = "github.com/PrismLauncher/Themes";
            platform = lib.platforms.all;
          };
        });
    in
    {
      packages = lib.genAttrs' [
        {
          name = "oreui";
          path = "Ore UI";
          license = lib.licenses.mit;
        }
      ] (theme: lib.nameValuePair "prismlauncher-icons-${theme.name}" (mkIconsPackage theme));
    };
}
