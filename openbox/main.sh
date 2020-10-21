#!/bin/sh
HOME=/home/cmte

test -d $HOME/.config/openbox || mkdir -p $HOME/.config/openbox
cp openbox/config/* $HOME/.config/openbox/
