#!/bin/fish
abbr --add update "sudo apt -V --update full-upgrade && flatpak update"
abbr --add apt-purge "apt remove --purge"
abbr --add apt-autopurge "apt -V autoremove --purge"

abbr --add ring "RING=yes"

abbr --add qemu-network-fix "sudo virsh net-start default"

# History expansion
abbr --add ! -r "^!.*" --position anywhere --function history_abbreviation
# ~/.config/fish/functions/history_expansion.fish

# ... to ../..
abbr --add .. --regex '^\.\.+$' --position command --function multicd

# Abbreviation to activate python virtual enviroment
abbr --add pyactivate --position command "source ./*/bin/activate.fish"

# Just some shortcuts
abbr --add py --position command python3
abbr --add py3 --position command python3
abbr --add ed --position command editor

# Tethering
abbr --add tether "sudo ifconfig -a | grep -P -o -- 'enx[[:xdigit:]]*(?=:)' | sudo dhclient"

# zoxide
abbr -a za 'zoxide add'
abbr -a zq 'zoxide query'
abbr -a zqi 'zoxide query -i'
