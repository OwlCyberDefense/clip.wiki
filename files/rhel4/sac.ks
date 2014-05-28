######################################################################
# Command section
######################################################################

#---------------------------------------------------------------------
# install a fresh system rather than upgrading an existing one.
#
install
cdrom

#---------------------------------------------------------------------
# language used during installation
#
lang en_US.UTF-8

#---------------------------------------------------------------------
# languages to install on the system
#
langsupport --default=en_US.UTF-8 en_US.UTF-8

#---------------------------------------------------------------------
# system keyboard type
#
keyboard us


#
network --device eth0 --bootproto=static --ip=10.1.2.12   --netmask=255.255.255.0 --hostname=COSMOS_SAC


#---------------------------------------------------------------------
# set the root password
#
rootpw password


#---------------------------------------------------------------------
# SELinux configuration
#
selinux --permissive

#---------------------------------------------------------------------
# authentication options
#
#   --enableshadow    use shadow passwords
#   --enablemd5       use md5 encryption of user passwords
#
authconfig --enableshadow --enablemd5

#---------------------------------------------------------------------
# timezone configuration
#
timezone --utc GMT
#---------------------------------------------------------------------
# bootloader configuration
#
bootloader --location=mbr

#---------------------------------------------------------------------
# perform a text-based installation
#
text




#---------------------------------------------------------------------
# reboot when installation is complete
#
reboot

######################################################################
# Packages section
######################################################################

%packages 

#pkg list -- Gabe
redhat-logos
basesystem
glibc
chkconfig
expat
iputils
libcap
device-mapper
gmp
bash
ncurses
perl
rpmdb-redhat
sysfsutils
file
ed
coreutils
krb5-libs
readline
rhpl
dbus
sysklogd
firefox
setools
udev
cyrus-sasl-md5
kernel-smp
prelink
cryptsetup
dump
dos2unix
attr
libjpeg
mailx
anacron
libsdp
mtr
patch
fbset
procmail
htmlview
setarch
dapl
tmpwatch
freetype
groff
libgssapi
libxslt
man
nano
cups-libs
pinfo
libxml2-python
lockdev
slocate
tcsh
xmlsec1
at
sudo
ipsec-tools
iptstate
autofs
openssh
pciutils
mdadm
system-config-network-tui
apr
alsa-lib
perl-DBI
libbonobo
# postgresql-libs
pango
libglade2
gnome-vfs2
gnome-python2
samba-client
perl-HTML-Tagset
perl-XML-Parser
perl-libxml-enno
Omni
VFlib2
Omni-foomatic
ghostscript
libogg
comps-extras
system-config-packages
system-logviewer
redhat-artwork
libexif
bitmap-fonts
gstreamer
sgml-common
xml-common
gail
SDL
gnome-python2-gtkhtml2
system-config-securitylevel
fonts-xorg-75dpi
libgnomeprintui22
xorg-x11
xorg-x11-tools
xorg-x11-xdm
libungif
imlib
libpng10
libgomp
boost
texinfo
compat-glibc-headers
compat-libcom_err
openmotif21
gnome-icon-theme
gnome-applets
gnome-vfs2-smb
gnome-desktop
ORBit
dbus-x11
xloadimage
gconf-editor
gnome-media
hwdata
libgcc
rootfiles
filesystem
termcap
glibc-common
audit-libs
bzip2-libs
e2fsprogs
ethtool
gdbm
hdparm
keyutils-libs
libacl
libselinux
checkpolicy
db4
libtermcap
mktemp
audit
keyutils
less
pcre
perl-Filter
psmisc
newt
usbutils
zlib
info
diffutils
findutils
grep
ash
gzip
module-init-tools
procps
lvm2
pyxf86config
rpm-libs
shadow-utils
dbus-glib
rpm
tar
cracklib-dicts
authconfig
selinux-policy-targeted
SysVinit
hotplug
hal
cyrus-sasl
kudzu
kernel
openldap
passwd
usermode
system-config-mouse
mailcap
rmt
dosfstools
elfutils
glib
lha
acl
libgcrypt
libusb
lsof
crontabs
libmthca
lksctp-tools
nc
pax
aspell-en
numactl
logrotate
redhat-menus
rsh
schedutils
netconfig
setuptool
symlinks
librdmacm
talk
telnet
traceroute
unzip
fontconfig
gpm
jwhois
libpng
libxml2
make
mgetty
mtools
nss_db
bind-utils
psacct
ftp
parted
gettext
pyOpenSSL
minicom
rpm-python
sysreport
time
wget
xmlsec1-openssl
xorg-x11-Mesa-libGL
libwvstreams
acpid
bluez-utils
cyrus-sasl-plain
iptables
libpcap
gnupg
nss_ldap
openssh-clients
nfs-utils
quota
sendmail
system-config-securitylevel-tui
vconfig
which
xinetd
gnome-mime-data
atk
libIDL
audiofile
gamin
perl-URI
libidn
curl
alchemist
PyXML
shared-mime-info
gtk2
gnome-keyring
libgnomecanvas
pygtk2-libglade
libgnome
libgnomeui
gnome-python2-bonobo
samba-common
mpage
perl-DateManip
perl-HTML-Parser
perl-libwww-perl
perl-libxml-perl
perl-XML-Encoding
pnm2ppa
ghostscript-fonts
ttmkfdir
xorg-x11-font-utils
lm_sensors
xorg-x11-xfs
urw-fonts
hal-cups-utils
dbus-python
evolution-data-server
eog
gtk-engines
desktop-backgrounds-basic
hicolor-icon-theme
compat-libstdc++-33
libdv
libieee1284
libraw1394
bitstream-vera-fonts
mikmod
intltool
gnutls
libmng
libcroco
openjade
docbook-dtds
gtkspell
arts
startup-notification
metacity
vte
xorg-x11-Mesa-libGLU
xorg-x11-xauth
xterm
gtkhtml2
rhgb
libgnomecups
fonts-xorg-100dpi
fonts-xorg-base
libgnomeprint22
librsvg2
system-config-printer-gui
w3c-libwww
gdk-pixbuf
tk
gphoto2
libgtop2
gtk2-engines
libf2c
libgnat
libobjc
libtool-libs
ncurses-devel
ruby-libs
libgcj4
glibc-headers
libmudflap
compat-libgcc-296
compat-glibc
compat-libstdc++-296
libdbi
gsl
libc-client
gnome-panel
gnome-libs
gnome-netstatus
nautilus
gnome-session
libgail-gnome
nautilus-media
gthumb
setup
tzdata
beecrypt
elfutils-libelf
glib2
libattr
libsepol
libstdc++
mingetty
iproute
net-tools
popt
slang
vim-minimal
cpio
gawk
grub
openssl
python
sed
MAKEDEV
cracklib
policycoreutils
util-linux
initscripts
mkinitrd
libuser
kbd
man-pages
bluez-libs
eject
hesiod
libgpg-error
lrzsz
bzip2
kernel-ib
pam_passwdqc
aspell
desktop-file-utils
ntsysv
libibverbs
tcp_wrappers
unix2dos
zip
binutils
libtiff
m4
bind-libs
bc
diskdumputils
rhnlib
nscd
syslinux
utempter
xorg-x11-libs
pam_ccreds
dhclient
kernel-utils
mkbootdisk
nfs-utils-lib
portmap
vixie-cron
cups
libart_lgpl
esound
ORBit2
distcache
pyorbit
GConf2
pygtk2
libbonoboui
gnome-python2-canvas
perl-Parse-Yapp
perl-XML-Dumper
psutils
ttfprint
foomatic
chkfontpath
system-config-printer
# ntp
libao
netpbm
libsoup
umb-scheme
scrollkeeper
qt
libwnck
xorg-x11-deprecated-libs
xsri
sane-backends
libgsf
xinitrc
gdm
system-config-display
gtk+
tclx
compat-db
libxklavier
libstdc++-devel
pkgconfig
libgcj
glibc-kernheaders
iiimf-libs
iiimf-gtk
bogl
libaio
openssl096b
cyrus-sasl-gssapi
redhat-release
gnome-terminal
control-center
yelp
eel2
xscreensaver
mkisofs
gnome-volume-manager
gstreamer-plugins

######################################################################

pam
pam-devel
python-devel

tcl	      # For SETools
tcl-devel     # ^^
tk	      # ^^
tk-devel      # ^^

######################################################################
# Pre/post install section
######################################################################
%post --nochroot

####  Copy files we will install later   #####

(
  echo in non-chrooted post section of kickstart
  [ -d /mnt/source ] || mkdir /mnt/source
  mount -o ro /tmp/cdrom /mnt/source 

  mkdir -p /mnt/sysimage/cosmos/install
  mkdir -p /mnt/sysimage/cosmos/install/futures/deps
  mkdir /mnt/sysimage/cosmos/install/tresys
  mkdir /mnt/sysimage/cosmos/install/imt
  
 cp /mnt/source/futures/* /mnt/sysimage/cosmos/install/futures/
 cp /mnt/source/futures/deps/* /mnt/sysimage/cosmos/install/futures/
 cp /mnt/source/tresys/* /mnt/sysimage/cosmos/install/tresys
 cp /mnt/source/imt/* /mnt/sysimage/cosmos/install/imt/
 

 umount /mnt/source
) >> /mnt/sysimage/root/postnochroot
 
%post
#!/bin/sh

# DO NOT MODIFY anything below here
SERVICES_REQ="atd auditd crond iptables network syslog xfs sshd httpd ntpd postgresql nagios"

# Deactivate all services first
active=`chkconfig --list | grep -i "3:on" | cut -d" " -f1`
echo "Removing services from runlevel 3: "
for service in $active
do
    echo $service
    `chkconfig --level 3 $service off`
done

# Now activate only the required services
echo "Adding required services to runlevel 3: "
for service in $SERVICES_REQ
do
    echo $service
    `chkconfig --level 35 $service on`
done





