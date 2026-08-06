{ stdenv }:

stdenv.mkDerivation {
  pname = "swaybar-script";
  version = "1.0";
  src = ./.;

  installPhase = ''
    chmod +x ./swaybar.sh
    mkdir -p $out/bin
    cp ./swaybar.sh $out/bin
  '';

  meta.description = "The script for swaybar";
}
