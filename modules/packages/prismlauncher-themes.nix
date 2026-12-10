{ lib, ... }: {
  perSystem =
    { pkgs, ... }:
    let
      mkThemePackage =
        {
          name,
          path,
          license,
        }:
        pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
          pname = "prismlauncher-theme-${name}";
          version = "2026-10-20_1792521461";

          src = pkgs.fetchFromGitHub {
            owner = "PrismLauncher";
            repo = "Themes";
            tag = finalAttrs.version;
            hash = "sha256-38UKMIfjskR1E6KAe1IEQyyJVZGJ+QKmq93hxOSG3BE=";
          };

          installPhase = ''
            runHook preInstall

            mkdir -p $out/share/PrismLauncher/themes/${lib.escapeShellArg path}
            cp -r themes/${lib.escapeShellArg path}/* $out/share/PrismLauncher/themes/${lib.escapeShellArg path}

            runHook postIntall
          '';

          meta = {
            inherit license;
            description = "PrismLauncher Theme \"${path}\"";
            homepage = "github.com/PrismLauncher/Themes";
            platform = lib.platforms.all;
          };
        });
    in
    {
      packages = lib.genAttrs' [
        {
          name = "oreui-dark-emerald";
          path = "Ore UI - Dark Emerald";
          license = lib.licenses.mit;
        }
      ] (theme: lib.nameValuePair "prismlauncher-theme-${theme.name}" (mkThemePackage theme));
    };
}
