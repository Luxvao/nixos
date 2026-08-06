#!/usr/bin/env bash

NIXOS_FOLDER=SUBSTITUTE_NIXOS_FOLDER

# First change directory into your nixos monolithic config
cd "$NIXOS_FOLDER"

selection=$(printf "a Rebuild Home Manager\nb Rebuild NixOS\nc Update Inputs\nd Collect Garbage (user)\ne Collect Garbage (root)" | fzf --height 20% --reverse --border --with-nth=2..)

case "$(awk '{ print $1 }' <<< $selection)" in
  "a")
  home-manager switch --flake .
  ;;
  "b")
  sudo nixos-rebuild switch --flake .
  ;;
  "c")
  nix flake update
  ;;
  "d")
  nix-collect-garbage -d
  ;;
  "e")
  sudo nix-collect-garbage -d
  ;;
esac
