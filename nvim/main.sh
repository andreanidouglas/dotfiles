#!/bin/sh

HOME=/home/cmte
DOTFILES=/home/cmte/dotfiles
LOCAL=$HOME/.config/nvim

# if $LOCAL does not exists, create it
test -d $LOCAL || mkdir -p $LOCAL

rm $LOCAL/init.vim 2>&1 > /dev/null
rm $LOCAL/lua/init.lua 2>&1 > /dev/null
ln -s $DOTFILES/nvim/init.lua $LOCAL/init.lua
mkdir -p $LOCAL/after/plugin

cp -s $DOTFILES/nvim/after/plugin/lsp.lua $LOCAL/after/plugin/lsp.lua
cp -s $DOTFILES/nvim/after/plugin/telescope.lua $LOCAL/after/plugin/telescope.lua
cp -s $DOTFILES/nvim/after/plugin/treesitter.lua $LOCAL/after/plugin/treesitter.lua

