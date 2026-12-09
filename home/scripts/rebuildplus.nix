{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellScriptBin "rebuildplus" ''
      set -e

      if [ -n "$1" ]; then
        msg="$* - rebuildplus auto rebuild"
      else
        msg="rebuildplus auto commit"
      fi

      read -p "Sure you want to rebuild your flake with commit message \"$msg\"? (y/n) " ans
      if [ "$ans" != "y" ] && [ "$ans" != "Y" ]; then
        echo "Aborted."
        exit 0
      fi

      cd ~/nix-config
      git add .

      if ! git diff --cached --quiet; then
        git commit -m "$msg"
        echo "...pushing to github ---------------------"
        git push
      else
        echo "...no changes to commit ---------------------"
      fi

      echo "...sudo nixos-rebuild switch --flake .#T14 ---------------------"
      sudo nixos-rebuild switch --flake .#T14
      cd ~
    '')
  ];
}{
  home.packages = [
    (pkgs.writeShellScriptBin "rebuildplus" ''
      set -e

      if [ -n "$1" ]; then
        msg="$* - rebuildplus auto rebuild"
      else
        msg="rebuildplus auto commit"
      fi

      read -p "Sure you want to rebuild your flake with commit message \"$msg\"? (y/n) " ans
      if [ "$ans" != "y" ] && [ "$ans" != "Y" ]; then
        echo "Aborted."
        exit 0
      fi

      cd ~/nix-config
      git add .

      if ! git diff --cached --quiet; then
        git commit -m "$msg"
        echo "...pushing to github ---------------------"
        git push
      else
        echo "...no changes to commit ---------------------"
      fi

      echo "...sudo nixos-rebuild switch --flake .#T14 ---------------------"
      sudo nixos-rebuild switch --flake .#T14
      cd ~

      if pgrep -f "[.]zen_wrapper" > /dev/null; then
        echo "...restarting .zen_wrapper ---------------------"
        pkill -f "[.]zen_wrapper" || true
        sleep 1
        nohup .zen_wrapper > /dev/null 2>&1 &
      fi
    '')
  ];
}
