#!/bin/sh

HOME=/home/cmte
DOTFILES=/home/cmte/dotfiles
LOCAL=$HOME/.config/nvim

test -d $LOCAL && mkdir -p $LOCAL

rm $LOCAL/init.vim 2>&1 > /dev/null
ln -s $DOTFILES/nvim/init.vim $LOCAL/init.vim
