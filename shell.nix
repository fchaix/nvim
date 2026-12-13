# Neovim 0.13 depuis nixpkgs master, pour tester avant que ça arrive dans
# nixos-unstable (branche `0.13` de cette config).
#
#   nix-shell                 # shell avec nvim 0.13
#   nix-shell --run 'nvim -v'
#   nix-shell --run 'neovide --neovim-bin "$(which nvim)"'
#
# Le pin est volontairement figé : bump = changer `rev` + `sha256` ci-dessous
# (nix store prefetch-file --unpack --json --hash-type sha256 <url>).
let
  rev = "a8dde009e2e7626f03be67baf7a2c446b239fe5a"; # master, neovim-unwrapped 0.13.0
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
    sha256 = "sha256-U4gOGmg6TTjrQQIS4p5wIpSmPxZa/lEc5p1cps2xel0=";
  }) { };
in
pkgs.mkShell {
  packages = [ pkgs.neovim ];
  shellHook = ''
    echo "neovim de test : $(nvim --version | head -1) (nixpkgs ${builtins.substring 0 7 rev})"
    echo "config chargée : $HOME/.config/nvim (branche $(git -C "$HOME/.config/nvim" branch --show-current 2>/dev/null))"
  '';
}
