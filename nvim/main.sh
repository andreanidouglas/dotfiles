#!/bin/sh

HOME=/home/cmte
DOTFILES=/home/cmte/dotfiles
LOCAL=$HOME/.config/nvim

# if $LOCAL does not exists, create it
test -d $LOCAL || mkdir -p $LOCAL

rm $LOCAL/init.vim 2>&1 > /dev/null
rm $LOCAL/lua/init.lua 2>&1 > /dev/null
ln -s $DOTFILES/nvim/init.vim $LOCAL/init.vim
mkdir -p $LOCAL/lua
ln -s $DOTFILES/nvim/lua/init.lua $LOCAL/lua/init.lua
