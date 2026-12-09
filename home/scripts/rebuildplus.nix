{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellScriptBin "rebuildplus" ''
      if [ -z "$1" ]; then        
        read -p "sure you want to rebuild your flake ? (y/n)" ans
        if [ "$ans" = "y" ]; then
          cd ~/nix-config
          git add .
          git commit -m "$1 - rebuildplus auto rebuild"
          echo "...adding, commiting and pushing $1 to github ---------------------"
          git push
          echo "...sudo nixos-rebuild switch --flake .#T14 ---------------------"
          sudo nixos-rebuild switch --flake .#T14
          cd
        fi
        exit 1
      fi
      read -p "sure you want to rebuild your flake ? (y/n)" ans
      if [ "$ans" = "y" ]; then
        cd ~/nix-config
        git add .
        git commit -m "rebuildplus auto rebuild"
        echo "...adding, commiting and pushing to github ---------------------"
        git push
        echo "...sudo nixos-rebuild switch --flake .#T14 ---------------------"
        sudo nixos-rebuild switch --flake .#T14
        cd
      fi
    '')
  ];
}