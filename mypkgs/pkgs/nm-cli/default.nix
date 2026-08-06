{ stdenv
, gawk
, fzf
, nixosFolderPath ? ""
}:

stdenv.mkDerivation {
  pname = "nm-cli";
  version = "1.0";
  src = ./.;

  installPhase = ''
    # Check whether nixosFolderPath was provided
    if [ -z "${nixosFolderPath}" ]; then
      echo "ERROR: nixosFolderPath was not provided! (nm-cli from mypkgs)"
      exit 1
    fi
    
    # Install binary
    chmod +x ./nm.sh
    mkdir -p $out/bin
    cp ./nm.sh $out/bin/nm

    # Patch it
    substituteInPlace $out/bin/nm \
      --replace SUBSTITUTE_NIXOS_FOLDER "${nixosFolderPath}" \
      --replace fzf "${fzf}/bin/fzf" \
      --replace awk "${gawk}/bin/awk"
  '';

  meta.description = "A simple fzf-based script to quickly manage the nixos installation";
}
