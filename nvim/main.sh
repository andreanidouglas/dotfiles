#!/bin/sh

HOME=/home/cmte
DOTFILES=/home/cmte/dotfiles
LOCAL=$HOME/.config/nvim

rm $LOCAL/init.vim
ln -s $DOTFILES/nvim/init.vim $LOCAL/init.vim
