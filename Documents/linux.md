# Some notes about Linux as a user/developer/sysadmin

## General

Hint for getting your sources.list as you want
```
debian-distro-info -af
ubuntu-distro-info -r -f --all
```

sources.list sid+experimental
```
deb http://debian.ethz.ch/debian sid main contrib non-free
deb http://debian.ethz.ch/debian experimental main contrib non-free
deb-src http://debian.ethz.ch/debian sid main contrib non-free
deb-src http://debian.ethz.ch/debian experimental main contrib non-free
```

sources.list debian gnu/kfreebsd
```
deb http://deb.debian.org/debian-ports unstable main
deb-src http://ftp.ch.debian.org/debian unstable main contrib non-free
deb http://deb.debian.org/debian-ports unreleased main
deb http://deb.debian.org/debian-ports experimental main
deb-src http://ftp.ch.debian.org/debian experimental main contrib non-free
```

## Check Debian upload

```
lftp -e 'ls pub/UploadQueue/*.dsc;exit' ftp.upload.debian.org
```

## Screenshot in Hyprland

```
hyprshot -m window --clipboard-only
```

## Desaturate camera

```
v4l2-ctl -c saturation=0
```

## Special function files

https://github.com/xen0vas/UserManager/issues/8#issuecomment-622936119

## Monitor resolution

```
auth=$(ps -ef |grep X | grep auth |sed s,.*-auth.,, | awk '{print $1}')
timeout 5 env XAUTHORITY=$auth DISPLAY=:0 xrandr |grep \ connected| sed s/$/\<br\>/g
```

## Locale settings

```
localectl set-locale LANG=en_US.UTF-8
```

## Security

```
# number of packages affected
debsecan |awk '{print $2}' |sort -u |wc -l
# number of CVE entries
debsecan |awk '{print $1}'|sort -uV
# detailed format output
debsecan --format detail > debsecan.txt
```

### Keyboard

```
# kbdinfo gkbled
scrolllock:off numlock:off capslock:off
# kbdinfo getmode 
graphics
# kbdinfo gkbmeta
escprefix
```

## Programming Languages

http://www.rosettacode.org/wiki/Category:Programming_Languages

## Compressing disk and memory

`apt install nohang zram-config`

`btrfs fi defragment -r -clzo .`   # compress existing data, needs btrfs and an option like compress=lzo

```
$ cat /etc/initramfs-tools/conf.d/compress 
COMPRESS=xz
```

## Popularity of window managers

`cat /home/*/.wm_style | awk '{wm[$0]++} END {for (n in wm) print wm[n] " " n}'`

## Web

`woff2_compress your.ttf|otf` saves a lot of bytes to transfer for custom fonts.

Tools to further minimize traffic: `pngquant optipng jpegoptim scour convert heif-`<kbd>tab</kbd><kbd>tab</kbd>

## Networking

`lltdscan -v |awk '/100 Mbit/ {print; print ""}' RS= -`

## RTL SDR

rtl-433
`rtl_433 -G4 -Csi`

dump1090
`dump1090 --interactive --metric`

## If the keyboard is broken

`setxkbmap us` in X11 or `loadkeys us` in the console/fb

## Check your disk read only or read write

```
badblocks -nsv /dev/sdX
badblocks -b4096 -sv /dev/sdX
```

## Wrapper scripts for binary only software

```
#!/bin/bash
latest=`ls -1d /opt/whatever-* | sort -Vr | head -1`
$latest/whatever "$@"
```

## TinySSHD (openssh/dropbear alternative)

```
systemctl daemon-reload
systemctl enable tinysshd.socket
```

## CPU Governor

View the current settings
`cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor`

If not on a laptop, or even then, if you need the extra CPU power change the governor
`echo performance | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor`

Set it forever with `/etc/default/cpufrequtils`
```
ENABLE="true"
GOVERNOR="performance"
MAX_SPEED=0
MIN_SPEED=0
```

## You don't like your browser or terminal

Find alternatives with
```
aptitude search '?provides(^www-browser$)'
aptitude search '?provides(^x-terminal-emulator$)'
```
you can also try x-display-manager, x-session-manager, x-window-manager.

## Python runtime

```
apt install pypy3
```

## Scripting GUI software

When software does not read input from stidn, and you can't use `(echo f) | pacman.c`:
```
pacman.c & sleep 0.1; win_id=$(xdotool search --onlyvisible --name "pacman" | head -n 1); xdotool windowactivate $win_id; xdotool key --window $win_id f
```

## Highresolution displays

Console
```
setfont -d default8x16
```

X
```
xrandr --output eDP-1 --mode 1920x1080 --scale 1.25x1.25
exec 
```

## RTL-SDR

Visualizing ADS-B signals from aircrafts
```
dump1090-mutability --net --metric --interactive
viz1090 --fullscreen --lat 47.5 --lon 8.2 --metric --uiscale 3
```
or
```
viz1090 --server adsb.1090mhz.uk --port 30005 --metric --uiscale 2
```
Maybe useful to have: https://github.com/alexmyczko/autoexec.bat/blob/master/mapdata.bin

`rtl_433` and `rtl_ais` are also interesting.

## autoconf

```
libtoolize --force
aclocal
autoheader
automake --force-missing --add-missing
autoconf
./configure
```

`autoconf -vif`

## dettato

```
for r in dettato dettato-evidence dettato-grouper dettato-drums; do for f in config.json model.safetensors; do curl -kL --create-dirs -o ~/dettato-weights/$r/$f https://huggingface.co/kobimusic/$r/resolve/main/$f; done; done
export DETTATO_WEIGHTS=~/dettato-weights
```

## systemd

```
set search domain
resolvectl domain ens11f0 somethi.ng
```
