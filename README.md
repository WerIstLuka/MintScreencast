# important
this has only been tested on my computer, i recommend setting up timeshift in case anything goes wrong

if something does go wrong open an issue or if you have programming experience feel free to make a PR

These packages come with ABSOLUTELY NO WARRANTY.

# Updates
if a muffin or xdg-desktop-portal-xapp update is in the repo then it will be installed so you either have to download the packages from the releases again when i update them or you can hold them using this command

```
apt hold gir1.2-meta-muffin-0.0 libmuffin-dev libmuffin0 muffin-common muffin-dbg muffin xdg-desktop-portal-xapp-dbg xdg-desktop-portal-xapp
```

to unhold them run

```
apt unhold gir1.2-meta-muffin-0.0 libmuffin-dev libmuffin0 muffin-common muffin-dbg muffin xdg-desktop-portal-xapp-dbg xdg-desktop-portal-xapp
```

# install
download the latest packages.tar.xz from the [releases](https://github.com/WerIstLuka/MintScreencast/releases/latest)

extract them and open the folder, then right click and 'open in terminal' and run this command

`apt deb *.deb`

this will install all packages

# building
use the `build.sh` script, you need `mint-dev-tools` installed
you also need to enable source code repos, do that in the 'software sources' application

# how its made
packages are built on linux Mint Cinnamon 27 with the latest updates installed and are tested on my system before a release is made

the xdg-desktop-portal-xapp patches are derived from a closed PR [here](https://github.com/linuxmint/xdg-desktop-portal-xapp/pull/31)
