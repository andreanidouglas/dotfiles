#!/bin/sh
HOME=/home/cmte

test -d $HOME/.config/wezterm || mkdir -p $HOME/.config/wezterm
ln -s $HOME/dotfiles/wezterm/wezterm.lua $HOME/.config/wezterm/wezterm.lua
