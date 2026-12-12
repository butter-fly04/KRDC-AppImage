#!/bin/sh

set -eu

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm \
	breeze                  \
	breeze-icons            \
	freerdp                 \
	krdc                    \
	kvantum                 \
	libkscreen              \
	libvncserver            \
	lxqt-qtplugin           \
	qqc2-desktop-style      \
	qt6ct

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano kiconthemes-mini
