if status is-interactive
    # Commands to run in interactive sessions can go here
end
alias dl='sudo nix-collect-garbage -d'
alias reb='sudo nixos-rebuild switch --flake ~/Nixos-Configuration#nixos'
alias v='nvim'
