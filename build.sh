#!/usr/bin/env bash

set -e

if [[ -d build ]]; then
	rm -rf build
fi

mkdir build

pushd build > /dev/null
	apt source muffin
	apt source xdg-desktop-portal-xapp

	rm *.tar.xz *.dsc

	# build muffin with Remote desktop................... true
	pushd muffin* > /dev/null
		patch -p1 < ../../patches/muffin/0001-true.patch
		mint-build
	popd > /dev/null

	# apply patch and build
	pushd xdg-desktop-portal-xapp* > /dev/null
		patch -p1 < ../../patches/xdg-desktop-portal-xapp/0001-Init-screencast.patch
		patch -p1 < ../../patches/xdg-desktop-portal-xapp/0003-Refactor-and-cleanu.patch
		patch -p1 < ../../patches/xdg-desktop-portal-xapp/0004-Present-the-screencast-picker-before-all-previews-lo.patch
		patch -p1 < ../../patches/xdg-desktop-portal-xapp/0005-Harden-screencast-start-and-muffin-session-handling.patch
		mint-build
	popd > /dev/null

popd > /dev/null

if [[ -d packages ]]; then
	rm -rf packages
fi

mkdir packages

cp build/*.deb packages/

tar -cvf packages.tar.xz packages/
