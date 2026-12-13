{
  lib,
  stdenvNoCC,
  makeWrapper,
  python3,
  bitwarden-cli,
  rofi,
  keyutils,
  xclip,
  wl-clipboard,
}:
let
  pythonEnv = python3.withPackages (ps: [
    ps.tldextract
    ps.pyperclip
  ]);
in
stdenvNoCC.mkDerivation {
  pname = "qute-bitwarden-enhanced";
  version = "0-unstable";

  src = ./qute-bitwarden-enhanced;
  dontUnpack = true;

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall
    install -Dm555 $src $out/share/qute-bitwarden-enhanced/qute-bitwarden-enhanced
    makeWrapper ${pythonEnv}/bin/python3 $out/bin/qute-bitwarden-enhanced \
      --add-flags $out/share/qute-bitwarden-enhanced/qute-bitwarden-enhanced \
      --prefix PATH : ${lib.makeBinPath [
        bitwarden-cli
        rofi
        keyutils
        xclip
        wl-clipboard
      ]}
    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/qute-bitwarden-enhanced --help > help.txt
    grep -q 'Enhanced Bitwarden userscript' help.txt
    grep -q 'tldextract' help.txt
    runHook postInstallCheck
  '';

  meta = {
    description = "Enhanced Bitwarden userscript for qutebrowser";
    homepage = "https://github.com/erickgonzalesdev/qute-bitwarden-enhanced";
    license = lib.licenses.gpl3Plus;
    mainProgram = "qute-bitwarden-enhanced";
    platforms = lib.platforms.linux;
  };
}
