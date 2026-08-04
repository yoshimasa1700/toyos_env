#!/bin/zsh
# Installs fzf (required by the tmux-fzf plugin) and all tmux plugins
# declared in ~/.tmux.conf. Run after 1_setup_links.zsh has created the
# ~/.tmux.conf symlink.

if [ ! -d "${HOME}/.fzf" ]; then
    echo "fzf not found, cloning and installing binary to ~/.fzf"
    git clone --depth 1 https://github.com/junegunn/fzf.git "${HOME}/.fzf"
    "${HOME}/.fzf/install" --bin
fi
mkdir -p "${HOME}/bin"
ln -sf "${HOME}/.fzf/bin/fzf" "${HOME}/bin/fzf"

~/.tmux/plugins/tpm/bin/install_plugins
