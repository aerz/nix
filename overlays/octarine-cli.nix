_final: prev: {
  octarine-cli = prev.stdenvNoCC.mkDerivation rec {
    pname = "octarine-cli";
    version = "0.5.0";

    src = prev.fetchurl {
      url = "https://octarine.app/releases/cli/${version}/octarine-cli-v${version}-aarch64-apple-darwin.tar.gz";
      hash = "sha256-5qnBdi6iPeA/TEwJHOyZnUPMoAQr6wrcMl+pg+UXkcU=";
    };

    sourceRoot = ".";
    dontStrip = true;

    installPhase = ''
      install -Dm755 octarine $out/bin/octarine
    '';

    meta = {
      description = "Command-line interface for Octarine workspaces";
      homepage = "https://octarine.app/cli";
      license = prev.lib.licenses.unfree;
      mainProgram = "octarine";
      platforms = ["aarch64-darwin"];
      sourceProvenance = prev.lib.sourceTypes.binaryNativeCode;
    };
  };
}
