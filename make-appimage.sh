#!/bin/sh

set -eu

ARCH=$(uname -m)
VERSION=$(pacman -Q krdc | awk '{print $2; exit}')
export ARCH VERSION
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/scalable/apps/krdc.svg
export DESKTOP=/usr/share/applications/org.kde.krdc.desktop
export STARTUPWMCLASS=krdc
export DEPLOY_KF=1

# Deploy dependencies. Pass the VNC and RDP plugins explicitly because KRDC
# loads them at runtime, so their dependencies would not be found otherwise.
quick-sharun \
	/usr/bin/krdc                                               \
	/usr/lib/qt6/plugins/krdc/krdc_vncplugin.so                 \
	/usr/lib/qt6/plugins/krdc/krdc_rdpplugin.so                 \
	/usr/lib/qt6/plugins/krdc/kcms/libkcm_krdc_vncplugin.so     \
	/usr/lib/qt6/plugins/krdc/kcms/libkcm_krdc_rdpplugin.so

# SPICE support is not bundled: it would pull in the whole GTK3/GStreamer
# stack for a protocol that VNC and RDP already cover.
rm -f ./AppDir/lib/qt6/plugins/krdc/krdc_spiceplugin.so \
	./AppDir/lib/qt6/plugins/krdc/kcms/libkcm_krdc_spiceplugin.so

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the app for 12 seconds, if the test fails due to the app
# having issues running in the CI use --simple-test instead
quick-sharun --test ./dist/*.AppImage
