# Copyright (C) 2009 Tresys Technology, LLC
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions
# are met:
# 1) Distributed source includes this license and disclaimer,
# 2) Binary distributions must reproduce the license and disclaimer in the 
#    documentation and/or other materials provided with the distribution,
# 3) Tresys and contributors may not be used to endorse or promote products 
#    derived from this software without specific prior written permission
#
# THIS SOFTWARE IS PROVIDED BY TRESYS ``AS IS'' AND ANY EXPRESS OR IMPLIED 
# WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF 
# MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO 
# EVENT SHALL  TRESYS OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, 
# INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
# (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
# LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
# ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
# (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
# SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

## Version .04  January 2008 ##
#
#  Date Created  : 2007-02-06 #
#
#  CHANGELOG:
#  - 2007-02-07:  Finished Mapping existing STIG scripts to DCID 6/3
#                 Sections. [St. Laurent]
#  - 2007-12-xx:  Initiated updates to reflect DCID PL4 Requirements
#                 [Tresys]
#  - 2008-01-xx:  Added/updated STIG scripts. Finalized kickstart
#                 procedures. [Tresys]
#  - 2008-02-13:  Changed grub password to be standard.  Deny 
#                 all icmp requests.
#
#
#  Profile Name: dcid-6-3-PL4-ks.1.0.txt
#  Profile Label: dcid-6-3-PL4-ks.1.0.txt
#
# Details: This KickStart file lists out DCID 6/3 Policy at the PL4
#          Confidentiality level.  Security settings are applied and
#          mapped to each specific PL4 section in DCID 6/3.
#
#          By setting these security features in a KickStart file
#          allows for an auditor to have a high degree of assurance
#          that a system is being setup meeting the security 
#          requirements the same (correct way) every time.
#
#          A SHA-1 should be created to ensure a degree of
#          resistance to unauthorized modification.
#
## Version .02  February 2007 ##
## Version .03  December 2007 ##
## Version .04  January 2008 ##



# The "install" command tells the system to install a fresh system
# rather than upgrade an existing system.  You must specify the type
# of installation in the form of:  cdrom, harddrive, nfs, url (ftp
# http installation).  The "install" command and the installation
# method command must be on separate lines. Examples: 
# url --url http://<server>/<dir>
#     --url ftp://<username>:<password>@<server>/<dir>   
#           Passwd is in CLEAR with ftp!!!  Not to be used.
# harddrive --partition=hda2--dir=/path/to/install-tree
# nfs --server=nfsserver.example.com --dir=/path/to/install-tree
install

# Perform the kickstart install in Text Mode.  Installs are
# performed in graphical mode by default.
text

# Defaults to a CD based install - disable if using URL or someother media
# Use the network option if installing from a remote installation tree.
cdrom

# Configure network information for the system.  The "network" 
# option configures networking information for installations from an
# installation tree on a remote server via NFS, FTP, or HTTP. DHCP 
# uses a DHCP server to get the network configuration information.
#network --bootproto dhcp

# Perform a remote install. 
# The network option is required if performing a remote install
#url --url http://<server>/<dir>
#url --ftp ftp://<username>:<password>@<server>/<dir> 


# The "lang" command sets the language to use during installation.
lang en_US

# The "langsupport" to install on the system.  The --default switch
# must be used if more than one language is specified.
langsupport --default en_US en_US

# The "keyboard" command is required to set the system keyboard type.
keyboard us

# The "mouse" command is required to configure the mouse type. 
# Giving no options will attempt to automatically detect the mouse.
#mouse


##### WARNING: THIS WILL ERASE YOUR SYSTEM #####
# A full backup should be performed before installation.
zerombr
clearpart --all


# PARTITION NOTES
# The following options are required under 'Disk Partition Information' 
# section in ks.cfg file, for creating the Logical Volume Manager (LVM) 
# partitions using kickstart.
 
   #Disk partitioning information
   #part pv.<id> 
   #volgroup <name> <partition>
   #logvol <mountpoint> --vgname=<volume_group_name> --size=<size> --name=<name>

   #EXAMPLE using LVM
   #part /boot --fstype ext3 --size=150
   #part swap --size=1024
   #part pv.01 --size=1 --grow
   #volgroup vg_root pv.01
   #logvol  /  --vgname=vg_root  --size=8192  --name=lv_root
   #logvol  /var  --vgname=vg_root  --size=4096  --name=lv_var
   #logvol  /tmp  --vgname=vg_root  --size=2048  --name=lv_tmp
   #logvol  /spare  --vgname=vg_root  --size=1  --grow  --name=lv_spare

partition /boot --fstype "ext3" --size=128 
partition pv.2 --size=0 --grow 
volgroup VolGroup00 pv.2
logvol swap --fstype swap --name=swapVol --vgname=VolGroup00 --size=512
logvol / --fstype ext3 --name=rootVol --vgname=VolGroup00 --size=1024 --grow
logvol /var --fstype ext3 --name=varVol --vgname=VolGroup00 --size=1024 --grow
logvol /home --fstype ext3 --name=homeVol --vgname=VolGroup00 --size=256 --grow
logvol /tmp --fstype ext3 --name=tmpVol --vgname=VolGroup00 --size=1024


# Specifies how the GRUB bootloader should be installed.
# Set a password to prevent any non-stadard boot options.
# The password should be changed after installation.
bootloader --location mbr --password 123)(*qweASD

# Set the root password.
# This should be changed after installation.
rootpw 123)(*qweASD

# Set the authentication options for the system.
# Similar to the authconfig command.
auth --passalgo=sha512 --enableshadow

# Set the timezone
timezone --utc America/New_York

# Disable selinux
# the RHEL policy's object classes conflict with
# the CLIP policy's.  Disable SELinux during install so that
# the policy can properly be installed and labeling can occur
# on the reboot after the manual portion of the CLIP install
selinux --disable

# Enable the firewall 
firewall --enabled --port=22:tcp --port=161:tcp --port=1002:tcp

# Reboot after installation is complete
reboot




# Install Packages.  This is site specific.
%packages
@base
policycoreutils-newrole
aide
sysstat
setools
audit
#####################################
# Remove tcpdump per STIG gen003865 #
#####################################
-tcpdump

#####################################
# Remove Packages for PL4 compliance#
#####################################
-xdelta
-nmap
-emacspeak
-byacc
-gimp-help
-splint
-perl-Crypt-SSLeay
-units
-perl-XML-Grove
-perl-XML-LibXML-Common
-perl-XML-SAX
-perl-XML-Twig
-valgrind
-valgrind-callgrind
-gimp-gap
-cdecl
-perl-XML-Dumper
-kernel-smp-devel
-blas
-lapack
-java-1.4.2-gcj-compat
-kernel-hugemem-devel
-kernel-devel
-perl-XML-Encoding
-gnome-games
-isdn4k-utils
-vnc
-vnc-server
#e2fsprogs
#kernel-smp
-tog-pegasus
-tog-pegasus-devel
-ethereal
-ethereal-gnome
-xchat
-vino
-gaim
-gnome-pilot
-bluez-utils
-bluez-utils-cups
-bluez-hcidump
-bluez-gnome
-yum-updatesd
-wpa_supplicant
-ypbind
-NetworkManager
-NetworkManagerDispatcher
-setools
-telnet
-wireless-tools
#@ office
#@ admin-tools
#@ editors
#@ system-tools
#@ gnome-desktop
#@ dialup
#@ base-x
#@ printing
#@ server-cfg
#@ graphical-internet
#kernel
-python-ldap
-httpd-suexec
-system-config-httpd
-psgml
-emacs-leim
-gimp-data-extras
-xcdroast
-perl-XML-LibXML
-gimp-print-plugin
-xsane-gimp
-gimp
#lvm2
-zsh
#net-snmp-utils
-rhythmbox
-gcc-g77
#grub
-texinfo
-octave
-dia
-perl-LDAP
-oprofile
-emacs
#system-config-printer-gui
-doxygen
-planner
-tux
-indent
-cdparanoia
-gcc-java
-gnomemeeting
#openoffice.org-i18n
#openoffice.org-libs
#openoffice.org
#firefox
-evolution
-xsane
-ctags
-cscope
-sane-frontends
-perl-XML-Parser
-php-mysql
-rcs
-perl-XML-NamespaceSupport
#get rid of rlogin
-rsh
-irda-utils
-lm_sensors
-portmap
-nfs-utils
-autofs
-finger
-tftp
-avahi
vlock

# needed to compile policy on RHEL5.1
rpm-build
gcc
checkpolicy

# for puppet:
ruby

%pre



##### No changes should be made beyond this point #####



%post
# Log %post errors

##########################################################################
# By default RHEL 5.4 does not use compat_net
# which means it expects to have a system that can label
# packets.  CLIP by default does not want to dynamically
# label packets so turn back on compat_net
##########################################################################
sed -i 's/\(kernel.*\)/\1 selinux_compat_net=1/' /boot/grub/grub.conf

##########################################################################
# install EPEL yum configuration
##########################################################################
rpm -i http://download.fedora.redhat.com/pub/epel/5/i386/epel-release-5-4.noarch.rpm

##########################################################################
# install oss yum configuration
##########################################################################
rpm -i http://oss.tresys.com/repo/clip-oss-1-0.noarch.rpm

yum -y install clip-puppet checkpolicy policycoreutils-newrole libselinux ovaldi
yum -y update pam iptables

puppet -d -l /root/install.log.puppet /etc/puppet/manifests/site.pp

#install clip after pam so we can overwrite the default files
#also after the puppet as its config does not take into account
#pam_tally3
yum -y install clip

# Install the policy very last after all other rpm installs
yum -y install selinux-policy-clip

# This function is used to fix the issue of the user not being able
# to enter new passwords for root and clipuser towards the end
# of the installation.
get_passwords() {
       #check numbers of chvt
	chvt 3
	clear
	echo "Please choose a root password"
	passwd root
	echo "Please choose a password for clipuser"
	passwd clipuser
	clear
	chvt 7
}

get_passwords </dev/tty3 >/dev/tty3 2>/dev/tty3

eject


#END OF KICKSTART FILE POST SETTINGS
