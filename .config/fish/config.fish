# Homebrew: HOMEBREW_* and INFOPATH, and /opt/homebrew/{bin,sbin} on PATH.
test -x /opt/homebrew/bin/brew
and /opt/homebrew/bin/brew shellenv fish | source

# Highest priority first. These go in front of everything above, including
# Homebrew and Nix (whose conf.d hook already added ~/.nix-profile/bin;
# --move puts it where this list says). Dirs that don't exist are skipped.
fish_add_path --global --move \
    ~/bin \
    ~/.nix-profile/bin \
    ~/.cargo/bin \
    ~/.cabal/bin \
    ~/.ghcup/bin \
    ~/.local/bin \
    /nix/var/nix/profiles/default/bin

set -gx EDITOR vim
set -gx RIPGREP_CONFIG_PATH ~/.ripgreprc

if status is-interactive
    command -q zoxide; and zoxide init fish | source
    command -q fzf; and fzf --fish | source
end

# Per-machine settings, not tracked. Runs last, so it can override the above.
# Add dirs there with `fish_add_path --global --append` to keep ~/bin first.
test -f ~/.config/fish/config.local.fish
and source ~/.config/fish/config.local.fish
