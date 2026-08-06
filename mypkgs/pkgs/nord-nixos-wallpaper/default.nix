{ stdenv }:

stdenv.mkDerivation {
  pname = "nord-wallpaper-nixos";
  version = "1.0";
  src = ./.;

  installPhase = ''
    mkdir $out
    cp wallpaper.png $out/wallpaper.png
  '';
}
