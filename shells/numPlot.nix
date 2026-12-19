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
  runtimeInputs = [
    pythonEnv
    pkgs.chromium
  ];
  text = ''
    set -euo pipefail

    export BROWSER="${pkgs.chromium}/bin/chromium"
    exec jupyter notebook
  '';
}
