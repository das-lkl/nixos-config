{ pkgs ? import <nixpkgs> {} }:

let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    numpy
    matplotlib
    jupyter
    notebook
    ipykernel
  ]);
in
pkgs.writeShellApplication {
  name = "numPlot";
  runtimeInputs = [ pythonEnv ];
  text = ''
    set -euo pipefail

    # Zen-Binary ermitteln (je nachdem, wie Zen bei dir installiert/verlinkt ist)
    if command -v zen-browser >/dev/null 2>&1; then
      export BROWSER="zen-browser"
    elif command -v zen >/dev/null 2>&1; then
      export BROWSER="zen"
    elif command -v zen-beta >/dev/null 2>&1; then
      export BROWSER="zen-beta"
    elif [ -x /run/current-system/sw/bin/zen ]; then
      export BROWSER="/run/current-system/sw/bin/zen"
    fi

    exec jupyter notebook
  '';
}