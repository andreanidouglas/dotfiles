#!/bin/sh
HOME=/home/cmte

test -d $HOME/.config/terminator || mkdir -p $HOME/.config/terminator
cp terminator/config $HOME/.config/terminator
