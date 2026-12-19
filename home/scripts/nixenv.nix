{ config, lib, pkgs, ... }:

let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    numpy
    matplotlib
    jupyter
    notebook
    ipykernel
  ]);

  numPlot = pkgs.writeShellApplication {
    name = "numPlot";
    runtimeInputs = [
      pythonEnv
      pkgs.chromium
    ];
    text = ''
      set -euo pipefail

      mkdir -p "$HOME/uni/3_HM3"
      export BROWSER="${pkgs.chromium}/bin/chromium"
      exec jupyter notebook --notebook-dir="$HOME/uni/3_HM3"
    '';
  };
in
{
  home.packages = [ numPlot ];
}
