#!/bin/sh
HOME=/home/cmte
DOTFILES=$HOME/dotfiles

rm $HOME/.Xresources
ln -s $DOTFILES/X/Xresources $HOME/.Xresources
