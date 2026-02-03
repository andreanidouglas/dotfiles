HOME=/home/cmte
NVIM_CONFIG=$HOME/.config/nvim

mkdir -p $NVIM_CONFIG
cp init.lua $NVIM_CONFIG/
cp -r lua $NVIM_CONFIG/
