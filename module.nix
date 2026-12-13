{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.qute-bitwarden-enhanced;
in
{
  options.programs.qute-bitwarden-enhanced = {
    enable = lib.mkEnableOption "qute-bitwarden-enhanced, a Bitwarden userscript for qutebrowser";

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.callPackage ./package.nix { };
      defaultText = "pkgs.callPackage ./package.nix { }";
      description = ''
        Wrapped userscript. The wrapper supplies Python, tldextract, pyperclip,
        bw, rofi, keyctl, xclip, and wl-copy.
      '';
    };

    keyBindings = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = ''
        Bind zl, zL, za, zn, and zt in qutebrowser normal mode.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    # The userscript finds bw via its wrapper. Login is interactive and runs
    # in the user's shell, so bw itself has to be on PATH. The same nixpkgs
    # derivation dedupes if it is already in home.packages.
    home.packages = [ pkgs.bitwarden-cli ];

    xdg.configFile."qutebrowser/userscripts/qute-bitwarden-enhanced".source = lib.getExe cfg.package;

    # qutebrowser writes its config only when this module is on. mkDefault
    # leaves an explicit true or false from the user's config alone.
    programs.qutebrowser.enable = lib.mkDefault true;

    programs.qutebrowser.keyBindings.normal = lib.mkIf cfg.keyBindings {
      zl = lib.mkDefault "spawn --userscript qute-bitwarden-enhanced";
      zL = lib.mkDefault "spawn --userscript qute-bitwarden-enhanced --auto-fill-single";
      za = lib.mkDefault "spawn --userscript qute-bitwarden-enhanced --add-uri";
      zn = lib.mkDefault "spawn --userscript qute-bitwarden-enhanced --create";
      zt = lib.mkDefault "spawn --userscript qute-bitwarden-enhanced --totp-only";
    };
  };
}
