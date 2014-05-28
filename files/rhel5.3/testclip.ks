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
mouse


##### WARNING: THIS WILL ERASE YOUR SYSTEM #####
# A full backup should be performed before installation.
zerombr yes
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
%packages --resolvedeps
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
# The post section of this kickstart file takes care of the secure
# configuraton of Red Hat according to DCID 6/3.
#
# Levels of Concern:
# Confidentiality PL4
# [ PL4 ]
##########################################################################


# The Red Hat provided GPG key Red Hat uses to sign all of our RPM packages
rpm --import /usr/share/rhn/RPM-GPG-KEY



##########################################################################
# By default RHEL 5.1 does not use compat_net
# which means it expects to have a system that can label
# packets.  CLIP by default does not want to dynamically
# label packets so turn back on compat_net
##########################################################################
sed -i 's/\(kernel.*\)/\1 selinux_compat_net=1/' /boot/grub/grub.conf

##########################################################################
# install EPEL yum configuration
##########################################################################
rpm -i http://download.fedora.redhat.com/pub/epel/5/i386/epel-release-5-3.noarch.rpm

##########################################################################
# install oss yum configuration
##########################################################################
rpm -i http://oss.tresys.com/projects/clip/chrome/site/files/rhel5.3/tresys-oss-1-0.noarch.rpm

yum -y install clip-puppet checkpolicy policycoreutils-newrole libselinux
yum -y install selinux-policy-clip
yum -y update pam
##########################################################################
# UNIX STIG v5r1
##########################################################################

## (GEN000020: CAT II) (Previously – G001) The IAO and SA will ensure, if
## configurable, the UNIX host is configured to require a password for access
## to single-user and maintenance modes.
echo "" >> /etc/inittab
echo "#Require password in single-user mode" >> /etc/inittab
echo "~~:S:wait:/sbin/sulogin" >> /etc/inittab

## (GEN000440: CAT II) (Previously – G012) The SA will ensure all logon attempts (both
## successful and unsuccessful) are logged to a system log file.
echo "auth.*							/var/log/authlog" >> /etc/syslog.conf

## (GEN000920: CAT II) (Previously – G023) The SA will ensure the root account
## home directory (other than ‘/’) has permissions of 700. Do not change the
## permissions of the ‘/’ directory to anything other than 0755.
chmod 700 /root

## (GEN000980: CAT II) (Previously – G026) The SA will ensure root can only log
## on as root from the system console, and then only when necessary to perform
## system maintenance.
echo "console" > /etc/securetty

## (GEN001080: CAT III) (Previously – G229) The SA will ensure the root shell
## is not located in /usr if /usr is partitioned.
/usr/sbin/usermod -s /bin/bash root

## (GEN001280: CAT III) (Previously – G042) The SA will ensure all manual page
## files (i.e.,files in the man and cat directories) have permissions of 644,
## or more restrictive.
find /usr/share/man -type f -not -perm 644 -exec chmod 644 {} \;

## (GEN001460: CAT IV) (Previously – G052) The SA will ensure all home
## directories defined in the /etc/passwd file exist.
for HOMEDIR in `cut -d: -f6 /etc/passwd`; do
if [  ! -d $HOMEDIR ]
then
	mkdir $HOMEDIR
fi
done;

## (GEN001560: CAT II) (Previously – G068) The user, application developers,
## and the SA will ensure user files and directories will have an initial
## permission no more permissive than 700, and never more permissive than 750.
for BASEDIR  in /home/* /root
do
	find $BASEDIR -type f -exec chmod 600 '{}' \;
	find $BASEDIR -type d -exec chmod 700 '{}' \;
done

## (GEN001580: CAT II) (Previously – G058) The SA will ensure run control
## scripts have permissions of 755, or more restrictive.
chmod 755 /etc/rc.d/init.d/*

## (GEN001620: CAT II) (Previously – G061) The SA will ensure run control
## scripts files do not have the suid or sgid bit set.
chmod ug-s /etc/rc.d/init.d/*

## (GEN001660: CAT II) (Previously – G611) The SA will ensure the owner of run
## control scripts is root.
chown root /etc/rc.d/init.d/*

## (GEN001680: CAT II) (Previously – G612) The SA will ensure the group owner
## of run control scripts is root, sys, bin, other, or the system default.
chgrp root /etc/rc.d/init.d/*

## (GEN001800: CAT II) (Previously – G038) The SA will ensure all
## default/skeleton dot files have permissions of 644, or more restrictive.
find /etc/skel -type f -exec chmod 644 '{}' \;

## (GEN001820: CAT II) The SA will ensure the owner of all default/skeleton
## dot files is root or bin.
find /etc/skel -type f -exec chown root '{}' \;

## (GEN002040: CAT I) The SA will ensure .rhosts, .shosts, hosts.equiv, nor
## shosts.equiv are used, unless justified and documented with the IAO.
for file in /root/.rhosts /root/.shosts /etc/hosts.equiv
do
	rm -f $file
	ln -s /dev/null $file
done

## (GEN002320: CAT II) (Previously – G501) The SA will ensure the audio devices
## have permissions of 644, or more restrictive.
sed -i -r "/sound|snd|mixer/ d" /etc/security/console.perms.d/50-default.perms
echo "SUBSYSTEM==\"sound|snd\", OWNER=\"root\", GROUP=\"root\", MODE=\"0644\"" > /etc/udev/rules.d/55-audio-perms.rules

## (GEN002340: CAT II) (Previously – G502) The SA will ensure the owner of
## audio devices is root.
# see GEN002320

## (GEN002360: CAT II) (Previously – G504) The SA will ensure the group owner
## of audio devices is root, sys, or bin.
# see GEN002320


## (GEN002560: CAT II) (Previously – G089) The SA will ensure the system and
## user umask is 077.
sed -i "/umask/ c\umask 077" /etc/bashrc
sed -i "/umask/ c\umask 077" /etc/csh.cshrc


## (GEN002640: CAT II) (Previously – G092) The SA will ensure logon capability
## to default system accounts (e.g., bin, lib, uucp, news, sys, guest, daemon,
## and any default account not normally logged onto) will be disabled by
## making the default shell /bin/false, /usr/bin/false, /sbin/false,
## /sbin/nologin, or /dev/null, and by locking the password.
for NAME in `cut -d: -f1 /etc/passwd`; do
	NAMEID=`id -u $NAME`
	if [ $NAMEID -lt 500 -a $NAME != 'root' ]; then
		/usr/sbin/usermod -L -s /dev/null $NAME
	fi
done

## (GEN003040: CAT II) The SA will ensure the owner of crontabs is root or the
## crontab creator.
chown root /etc/cron.hourly/*
chown root /etc/cron.daily/*
chown root /etc/cron.weekly/*
chown root /etc/cron.monthly/*
chown root /etc/cron.d/*
chown root /var/spool/cron/*

## (GEN003060: CAT II) The SA will ensure default system accounts (with the
## possible exception of root) will not be listed in the cron.allow file. If
## there is only a cron.deny file, the default accounts (with the possible
## exception of root) will be listed there.
echo 'root' > /etc/cron.allow
awk -F: '{print $1}' /etc/passwd | grep -v root > /etc/cron.deny

## (GEN003080: CAT II) (Previously – G205) The SA will ensure crontabs have
## permissions of 600, or more restrictive, (700 for some Linux crontabs, which
## is detailed in the UNIX Checklist).
chmod -R 700 /etc/cron.daily
chmod -R 700 /etc/cron.hourly
chmod -R 700 /etc/cron.weekly
chmod -R 700 /etc/cron.monthly
chmod 600 /etc/crontab
chmod -R 600 /etc/cron.d
chmod -R 600 /var/spool/cron

## (GEN003100: CAT II) (Previously – G206) The SA will ensure cron and crontab
## directories have permissions of 755, or more restrictive.
chmod 755 /etc/cron.hourly
chmod 755 /etc/cron.daily
chmod 755 /etc/cron.weekly
chmod 755 /etc/cron.monthly
chmod 755 /etc/cron.d
chmod 755 /var/spool/cron

## (GEN003120: CAT II) (Previously – G207) The SA will ensure the owner of the
## cron and crontab directories is root or bin.
chown root /etc/cron.hourly
chown root /etc/cron.daily
chown root /etc/cron.weekly
chown root /etc/cron.monthly
chown root /etc/cron.d
chown root /var/spool/cron

## (GEN003140: CAT II) (Previously – G208) The SA will ensure the group owner
## of the cron and crontab directories is root, sys, or bin.
chgrp root /etc/cron.hourly
chgrp root /etc/cron.daily
chgrp root /etc/cron.weekly
chgrp root /etc/cron.monthly
chgrp root /etc/cron.d
chgrp root /var/spool/cron

## (GEN003180: CAT II) (Previously – G210) The SA will ensure cron logs have
## permissions of 600, or more restrictive.
touch /var/log/cron
chmod 600 /var/log/cron

## (GEN003300: CAT II) (Previously – G212) The SA will ensure the at.deny file
## is not empty.
awk -F: '{print $1}' /etc/passwd | grep -v root > /etc/at.deny

## (GEN003320: CAT II) (Previously – G213) The SA will ensure default system
## accounts (with the possible exception of root) are not listed in the
## at.allow file. If there is only an at.deny file, the default accounts
## (with the possible exception of root) will be listed there.
echo "root" > /etc/at.allow

## (GEN003340: CAT II) (Previously – G214) The SA will ensure the at.allow and
## at.deny files have permissions of 600, or more restrictive.
chmod 600 /etc/at.allow
chmod 600 /etc/at.deny

## (GEN003400: CAT II) (Previously – G625) The SA will ensure the at (or
## equivalent) directory has permissions of 755, or more restrictive.
chmod 755 /var/spool/at/spool

## (GEN003420: CAT II) (Previously – G626) The SA will ensure the owner and
## group owner of the at (or equivalent) directory is root, sys, bin, or daemon.
chown root:root /var/spool/at/spool

## (GEN003460: CAT II) (Previously – G629) The SA will ensure the owner and
## group owner of the at.allow file is root.
chown root:root /etc/at.allow

## (GEN003480: CAT II) (Previously – G630) The SA will ensure the owner and
## group owner of the at.deny file is root.
chown root:root /etc/at.deny

## (GEN003500: CAT III) The SA will ensure core dumps are disabled or
## restricted.
echo "* - core 0" >> /etc/security/limits.conf

## (GEN003520: CAT III) The SA will ensure the owner and group owner of the
## core dump  data directory is root with permissions of 700, or more
## restrictive.
chown root:root /var/crash
chmod -R 700 /var/crash

## (GEN003740: CAT II) (Previously – G108) The SA will ensure the inetd.conf
## (xinetd.conf for Linux) file has permissions of 440, or more restrictive.
## The Linux xinetd.d directory will have permissions of 755, or more
## restrictive. This is to include any directories defined in the includedir
## parameter.
chmod 755 /etc/xinetd.d
# Follow the spirit of the STIG, 
# make conf files in xinet.d as locked down as xinetd.conf
chmod 440 "/etc/xinetd.d/*"
chmod 440 /etc/xinetd.conf

## (GEN003760: CAT II) (Previously – G109) The SA will ensure the owner of the
## services file is root or bin.
chown root /etc/services

## (GEN003780: CAT II) (Previously – G110) The SA will ensure the services
## file has permissions of 644, or more restrictive.
chmod 644 /etc/services

## (GEN003860: CAT III) (Previously – V046) The SA will ensure finger is not
## enabled.
/sbin/chkconfig finger off

## (GEN004360: CAT II) (Previously – G127) The SA will ensure the aliases file
## is owned by root.
chown root /etc/aliases

## (GEN004380: CAT II) (Previously – G128) The SA will ensure the aliases file
## has permissions of 644, or more restrictive.
chmod 644 /etc/aliases

## (GEN004440: CAT IV) (Previously – G133) The SA will ensure the sendmail
## logging level (the detail level of e-mail tracing and debugging
## information) in the sendmail.cf file is set to a value no lower than
## nine (9).
sed -i '/LogLevel/ c\O LogLevel=9' /etc/mail/sendmail.cf

## (GEN004480: CAT II) (Previously – G135) The SA will ensure the owner of the
## critical sendmail log file is root.
chown root /var/log/maillog

## (GEN004500: CAT II) (Previously – G136) The SA will ensure the critical
## sendmail log file has permissions of 644, or more restrictive.
chmod 640 /var/log/maillog

## (GEN004540: CAT II) The SA will ensure the help sendmail command is
## disabled.
mv /etc/mail/helpfile /etc/mail/helpfile.bak
echo "" > /etc/mail/helpfile
sed -i '/HelpFile/s/^/#/' /etc/mail/sendmail.cf

## (GEN004560: CAT II) (Previously – G646) To help mask the e-mail version,
## the SA will use the following in place of the original sendmail greeting
## message:
##   O SmtpGreetingMessage= Mail Server Ready ; $b
sed -i '/SmtpGreetingMessage/ c\O SmtpGreetingMessage= Mail Server Ready ; $b' /etc/mail/sendmail.cf

## (GEN004580: CAT I) (Previously – G647) The SA will ensure .forward files
## are not used.
for HOMEDIR in `cut -d: -f6 /etc/passwd`; do
if [ -f $HOMEDIR/.forward ]
then
	rm $HOMEDIR/.forward
fi
done;

## (GEN004640: CAT I) (Previously – V126) The SA will ensure the decode entry
## is disabled (deleted or commented out) from the alias file.
sed --in-place s/^decode\:/\#decode\:/ /etc/aliases
/usr/bin/newaliases

## (GEN004880: CAT II) (Previously – G140) The SA will ensure the ftpusers
## file exists.
touch /etc/ftpusers

## (GEN004900: CAT II) (Previously – G141) The SA will ensure the ftpusers
## file contains the usernames of users not allowed to use FTP, and contains,
## at a minimum, the system pseudo-users usernames and root.
echo -n > /etc/ftpusers
for NAME in `cut -d: -f1 /etc/passwd`; do
	NAMEID=`id -u $NAME`
	if [ $NAMEID -lt 500 ]; then
		echo $NAME >> /etc/ftpusers
	fi
done;

## (GEN004920: CAT II) (Previously – G142) The SA will ensure the owner of the
## ftpusers file is root.
chown root /etc/ftpusers

## (GEN004940: CAT II) (Previously – G143) The SA will ensure the ftpusers
## file has permissions of 640, or more restrictive.
chmod 640 /etc/ftpusers

## (GEN005000: CAT I) (Previously – G649) The SA will implement the anonymous
## FTP account with a non-functional shell such as /bin/false.
/usr/sbin/usermod -s /dev/null ftp

## (GEN005360: CAT II) The SA will ensure the owner of the snmpd.conf file is root with a group
## owner of sys and the owner of MIB files is root with a group owner of sys or the application.
chown root:sys /etc/snmp/snmpd.conf

## (GEN005400: CAT II) (Previously – G656) The SA will ensure the owner of the
## /etc/syslog.conf file is root with permissions of 640, or more restrictive.
chown root /etc/syslog.conf
chmod 640 /etc/syslog.conf

## (GEN005420: CAT II) (Previously – G657) The SA will ensure the group owner
## of the /etc/syslog.conf file is root, sys, or bin.
chgrp root /etc/syslog.conf

## (GEN005740: CAT II) (Previously – G178) The SA will ensure the owner of the
## export configuration file is root.
chown root /etc/exports

## (GEN005760: CAT III) (Previously – G179) The SA will ensure the export
## configuration file has permissions of 644, or more restrictive.
chmod 644 /etc/exports

## (GEN006100: CAT II) (Previously – L050) The SA will ensure the owner of
## the/etc/samba/smb.conf file is root.
chown root /etc/samba/smb.conf

## (GEN006120: CAT II) (Previously – L051) The SA will ensure the group owner
## of the /etc/samba/smb.conf file is root.
chgrp root /etc/samba/smb.conf

## (GEN006140: CAT II) (Previously – L052) The SA will ensure the
## /etc/samba/smb.conf file has permissions of 644, or more restrictive.
chmod 644 /etc/samba/smb.conf

## (GEN006160: CAT II) (Previously – L054) The SA will ensure the owner of
## smbpasswd is root.
chown root /usr/bin/smbpasswd

## (GEN006180: CAT II) (Previously – L055) The SA will ensure group owner of
## smbpasswd is root.
chgrp root /usr/bin/smbpasswd

## (GEN006200: CAT II) (Previously – L057) The SA will configure permissions
## for smbpasswd to 600, or more restrictive.
chmod 600 /usr/bin/smbpasswd

## (GEN006260: CAT II) (Previously – L154) The SA will ensure the
## /etc/news/hosts.nntp file has permissions of 600, or more restrictive.
chmod 600 /etc/news/hosts.nntp

## (GEN006300: CAT II) (Previously – L158) The SA will ensure the
## /etc/news/nnrp.access file has permissions of 600, or more restrictive.
chmod 600 /etc/news/nnrp.access

## (GEN006320: CAT II) (Previously – L160) The SA will ensure the
## /etc/news/passwd.nntp file has permissions of 600, or more restrictive.
chmod 600 /etc/news/passwd.nntp

## (GEN006340: CAT II) (Previously – L162) The SA will ensure the owner of all
## files under the /etc/news subdirectory is root or news.
chown -R root /etc/news/*

## (GEN006360: CAT II) (Previously – L164) The SA will ensure the group owner
## of all files in /etc/news is root or news.
chgrp -R root /etc/news/*

## (GEN006280: CAT II) (Previously – L156) The SA will ensure the
## /etc/news/hosts.nntp.nolimit file has permissions of 600, or more
## restrictive.
chmod 600 /etc/news/hosts.nntp.nolimit

## (GEN006520: CAT II) (Previously – G189) The SA will ensure security tools
## and databases have permissions of 740, or more restrictive.
chmod 740 /etc/rc.d/init.d/iptables
chmod 740 /sbin/iptables
chmod 740 /usr/share/logwatch/scripts/services/iptables

## (LNX00160: CAT II) (Previously – L074) The SA will ensure the grub.conf
## file has permissions of 600, or more restrictive.
chmod 600 /boot/grub/grub.conf

## (LNX00220: CAT II) (Previously – L080) The SA will ensure the lilo.conf
## file has permissions of 600 or more restrictive.
chmod 600 /etc/lilo.conf

## (LNX00400: CAT II) (Previously – L044) The SA will ensure the owner of the
## /etc/login.access or /etc/security/access.conf file is root.
chown root /etc/security/access.conf

## (LNX00420: CAT II) (Previously – L045) The SA will ensure the group owner
## of the /etc/login.access or /etc/security/access.conf file is root.
chgrp root /etc/security/access.conf

## (LNX00440: CAT II) (Previously – L046) The SA will ensure /etc/login.access
## or /etc/security/access.conf file will be 640, or more restrictive.
chmod 640 /etc/security/access.conf

## (LNX00480: CAT II) (Previously – L204) The SA will ensure the owner of the
## /etc/sysctl.conf file is root.
chown root /etc/sysctl.conf

## (LNX00500: CAT II) (Previously – L206) The SA will ensure the group owner
## of the /etc/sysctl.conf file is root.
chgrp root /etc/sysctl.conf

## (LNX00520: CAT II) (Previously – L208) The SA will ensure the
## /etc/sysctl.conf file has permissions of 600, or more restrictive.
chmod 600 /etc/sysctl.conf

## (LNX00580: CAT I) (Previously – L222) The SA will disable the
## Ctrl-Alt-Delete sequence unless the system is located in a controlled
## access area accessible only by SAs.
sed -i "s/ca\:\:ctrlaltdel/\#ca\:\:ctrlaltdel/" /etc/inittab

## (LNX00620: CAT II) The SA will ensure the group owner of the /etc/securetty
## file is root, sys, or bin.
chgrp root /etc/securetty

## (LNX00640: CAT II) The SA will ensure the owner of the /etc/securetty file
## is root.
chown root /etc/securetty

## (LNX00660: CAT II) The SA will ensure the /etc/securetty file has
## permissions of 640, or more restrictive.
chmod 640 /etc/securetty


##########################################################################
# DCID 6/3 PL4
##########################################################################

## 4.B.4 Protection Level 4

# 4.B.4.a(1) 
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(1)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(1)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT


# 4.B.4.a(2) 
# KickStart Actions: All ext3 file systmes have been mounted with the ACL
#                    setting to allow for a finer granualrity of DAC.
#                    (See:  getfacl and setfacl man pages).
#                    Create ACL and other security features during
#                    the mounting of each file system (/etc/fstab).

	# Implemented in GEN002420


# 4.B.4.a(3)  
# KickStart Actions: None - CLIP policy specific


# 4.B.4.a(4)  
# KickStart Actions: 

	# 4.B.4.a(4)(a) 
	# KickStart Actions: 
	
	# 4.B.4.a(4)(b) 
	# KickStart Actions: 
	
	# 4.B.4.a(4)(c) 
	# KickStart Actions: 
	
	# 4.B.4.a(4)(d) 
	# KickStart Actions: 
	
	# 4.B.4.a(4)(e) 
	# KickStart Actions: 
	
		# 4.B.4.a(4)(e)1. 
		# KickStart Actions: 
		
		# 4.B.4.a(4)(e)2. 
		# KickStart Actions: 
	
		
# 4.B.4.a(5) 
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(5)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(5)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(5)(c)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(5)(d)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	#(FOUO)
	#4.B.4.a(5)(e)
	#KickStart Actions: None - PROCEDURAL REQUIREMENT



# 4.B.4.a(6) 
# KickStart Actions: None

	# 4.B.4.a(6)(a)
	# KickStart Actions: None

	# 4.B.4.a(6)(b)
	# KickStart Actions: Reset the permissions of /etc/syslog.conf to 640 and set
	#                   /var/{run,log}/{wtmp,utmp} files to 664.

		# Implemented in GEN001260
		# Implemented in GEN005400
		# Implemented in GEN005420
		# Implemented in GEN004500
		# Implemented in GEN004480
		# Implemented in GEN003180


	# 4.B.4.a(6)(c)
	# KickStart Actions: Log rotation to 90 days (12 weeks) and turn compression on.
	#                    This will have to up'd if system does not retain backups
	#                    for 5 years  (e.g., tape backup).

		# Implemented in GEN002860

	# 4.B.4.a(6)(d)
	# KickStart Actions: Turn on the Audit Daemon and set permissions

		# Implemented in GEN002660
		# Implemented in GEN002680
		# Implemented in GEN002700

		# 4.B.4.a(6)(d)(1)
		# KickStart Actions: None, This is met with the /var/log/wtmp and 
		#                    /var/log/utmp files. Permissions have been set 
		#                    correctly above.
		#                    See Section 4.B.4.a(6)(d)(2)

		# 4.B.4.a(6)(d)(2)
		# KickStart Actions: This will require refinement.  
		#                    Commented rules do not insert w/o an error.

			# Implemented in GEN002720
			# Implemented in GEN002740
			# Implemented in GEN002760
			# Implemented in GEN002780
			# Implemented in GEN002800
			# Implemented in GEN002820
			# Implemented in GEN002840

		# 4.B.4.a(6)(d)(3)
		# KickStart Actions: All authentication attemps will be monitored
		#                    in /var/log/messages.

			# Implemented in GEN003660
			# Implemented in GEN000440
			# Implemented in GEN004440

# 4.B.4.a(7) 
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 4.B.4.a(8) 
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(8)(a)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(8)(b) 
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 4.B.4.a(9) 
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(9)(a) 
	# KickStart Actions:  

	# 4.B.4.a(9)(b)
	# KickStart Actions:  POLICY

	# 4.B.4.a(9)(c) 
	# KickStart Actions:  

	# 4.B.4.a(9)(d) 
	# KickStart Actions:  

# 4.B.4.a(10)  
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(10)(a) 
	# KickStart Actions:  

	# 4.B.4.a(10)(b) 
	# KickStart Actions:  

# 4.B.4.a(11) 
# KickStart Actions:  None

	# 4.B.4.a(11)(a)
	# KickStart Actions:  None

	# 4.B.4.a(11)(b)
	# KickStart Actions:  None

	# 4.B.4.a(11)(c)
	# KickStart Actions: The following item have been set to meet this policy. 
	# Note:
	# Investigating using PAM for preventing 10 recent passwords- doesn't appear
	# to be easily done using pam_passwdqc

		# Implemented in GEN000580
		# Implemented in GEN000600

	# 4.B.4.a(11)(d)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(11)(e)
	# KickStart Actions: Change the password expiration time from undefined to 60 days.
	#                    Users cannot change passwords more than once a day.

		# Implemented in GEN000700
		# Implemented in GEN000540

	# 4.B.4.a(11)(f)
	# KickStart Actions: opasswd file creation in /etc/security/opasswd 
	#                    for non-replication. 

		# Implemented in GEN000800

	# 4.B.4.a(11)(g)
	# KickStart Actions: Additional I&A Security. 
	#                    Protection of authenticators to perserve confidentiality and 
	#                    integrity.  Red Hat encrypts authenticators using the MD5
	#                    Message Digest.

		# Implemented in GEN001380
		# Implemented in GEN001400
		# Implemented in GEN001420
		# Implemented in GEN000560

# 4.B.4.a(12) 
# KickStart Actions:  See 4.B.4.a(9)(c); specifically passwdqc


# 4.B.4.a(13) 
# KickStart Actions: By default ssh uses Triple DES.  This script will edit
#                    the /etc/ssh/ssh_config file to use stronger encryption.
#                    AES with 256-bit key Cycpher Block Chaining  

	# Implemented in GEN005500


# 4.B.4.a(14) 
# KickStart Actions: None

	# 4.B.4.a(14)(a) 
	# KickStart Actions:  

	# 4.B.4.a(14)(b) 
	# KickStart Actions:  


# 4.B.4.a(15) 
# KickStart Actions:  

	# 4.B.4.a(15)(a) 
	# KickStart Actions:  

	# 4.B.4.a(15)(b) 
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 4.B.4.a(15)(c) 
	# KickStart Actions:  

	# 4.B.4.a(15)(d)  
	# KickStart Actions:  

	# 4.B.4.a(15)(e) 
	# KickStart Actions:  


# 4.B.4.a(16)  
# KickStart Actions:  None - PROCEDURAL REQUIREMENT


# 4.B.4.a(17) 
# KickStart Actions: Restrict Root Logins and Least Privilege Enhancements.

	# Implemented in GEN000020


# 4.B.4.a(18) 
# KickStart Actions: None


# 4.B.4.a(19) 
# KickStart Actions: Centralized Time


# 4.B.4.a(20) 
# KickStart Actions: None


# 4.B.4.a(21) 
# KickStart Actions: None

	# 4.B.4.a(21)(a)
	# KickStart Actions: Interactive Shell setting here.
	# Gnome screen-saver line command tool -->  needs to be tested.
	# gconftool-2 --direct \
	#   --config-source xml:readwrite:/etc/gconf/gconf.xml.mandatory \
	#   --type int \
	#   --set /apps/gnome-screensaver/idle_delay 15

	# 4.B.4.a(21)(b)
	# KickStart Actions: None

	# 4.B.4.a(21)(c)
	# KickStart Actions: None


# 4.B.4.a(22) 
# KickStart Actions: None


# 4.B.4.a(23) 
# KickStart Actions: None

	# 4.B.4.a(23)(a)
	# KickStart Actions: See Section 4.B.4.a(23)(b)

	# 4.B.4.a(23)(b)
	# KickStart Actions: Banner Settings

		# Implemented in GEN000400

# 4.B.4.a(24) 
# KickStart Actions: None

	# 4.B.4.a(24)(a)
	# KickStart Actions: None

	# 4.B.4.a(24)(b)
	# KickStart Actions: Set an inactive shell timeout - likely going away in March STIG

		# Implemented in GEN000500

	# 4.B.4.a(24)(c)
	# KickStart Actions: None

		# Implemented in GEN000460
		# Implemented in GEN000480

	# 4.B.4.a(24)(d)
	# KickStart Actions: None

# 4.B.4.a(25) 
# KickStart Actions: None
	 
	# 4.B.4.a(25)(a)
	# KickStart Actions: None

	# 4.B.4.a(25)(b)
	# KickStart Actions: None

	# 4.B.4.a(25)(c)
	# KickStart Actions: None

	# 4.B.4.a(25)(d)
	# KickStart Actions: None - Will need to down load an encryption package like "secret agent"


# 4.B.4.a(26) 
# KickStart Actions: None

	# 4.B.4.a(26)(a)
	# KickStart Actions: None
	 
		# 4.B.4.a(26)(a)(1)
		# KickStart Actions: None

		# 4.B.4.a(26)(a)(2)
		# KickStart Actions: None

		# 4.B.4.a(26)(a)(3)
		# KickStart Actions:
	
			# Implemented in GEN005500

		# 4.B.4.a(26)(a)(4)
		# KickStart Actions: None

	# 4.B.4.a(26)(b)
	# KickStart Actions: None


# 4.B.4.a(27)  
# KickStart Actions: 




### DCID 6/3 PL4
# 4.B.4 Protection Level 4

# 4.B.4.b --  Requirements for system assurance at PL4
# KickStart Actions: None

# 4.B.4.b(1) 
# KickStart Actions: 

# 4.B.4.b(2) 
# KickStart Actions: None

	# 4.B.4.b(2)(a)
	# KickStart Actions: None

	# 4.B.4.b(2)(b)
	# KickStart Actions: None

# 4.B.4.b(3) 
# KickStart Actions: None

# 4.B.4.b(4) 
# KickStart Actions: None

	# 4.B.4.b(4)(a)
	# KickStart Actions: None

	# 4.B.4.b(4)(b)
	# KickStart Actions: None

	# 4.B.4.b(4)(c)
	# KickStart Actions: None

	# 4.B.4.b(4)(d)
	# KickStart Actions: None

# 4.B.4.b(5) 
# KickStart Actions: None

	# 4.B.4.b(5)(a)
	# KickStart Actions: Expected Operations

		# Implemented in GEN003600
		# Implemented in GEN003700
		# Implemented in GEN003740
		# Implemented in GEN003860
		# Implemented in GEN003960
		# Implemented in GEN003980
		# Implemented in GEN004000
		# Implemented in GEN005600

	# 4.B.4.b(5)(b)
	# KickStart Actions: Actions Listed Below

		# Implemented in GEN000920
		# Implemented in GEN000980
		# Implemented in GEN001020
		# Implemented in GEN001080
		# Implemented in GEN001120
		# Implemented in GEN001280
		# Implemented in GEN001460
		# Implemented in GEN001560
		# Implemented in GEN001580
		# Implemented in GEN001620
		# Implemented in GEN001660
		# Implemented in GEN001680
		# Implemented in GEN001720
		# Implemented in GEN001740
		# Implemented in GEN001760
		# Implemented in GEN001780
		# Implemented in GEN001800
		# Implemented in GEN001820
		# Implemented in GEN002040
		# Implemented in GEN002120
		# Implemented in GEN002160
		# Implemented in GEN002180
		# Implemented in GEN002200
		# Implemented in GEN002220
		# Implemented in GEN002320
		# Implemented in GEN002340
		# Implemented in GEN002360
		# Implemented in GEN002560
		# Implemented in GEN002640
		# Implemented in GEN002980
		# Implemented in GEN003040
		# Implemented in GEN003060
		# Implemented in GEN003080
		# Implemented in GEN003100
		# Implemented in GEN003120
		# Implemented in GEN003140
		# Implemented in GEN003200
		# Implemented in GEN003240
		# Implemented in GEN003260
		# Implemented in GEN003300
		# Implemented in GEN003320
		# Implemented in GEN003340
		# Implemented in GEN003400
		# Implemented in GEN003420
		# Implemented in GEN003460
		# Implemented in GEN003480
		# Implemented in GEN003500
		# Implemented in GEN003520
		# Implemented in GEN003760
		# Implemented in GEN003780
		# Implemented in GEN004360
		# Implemented in GEN004380
		# Implemented in GEN004540
		# Implemented in GEN004560
		# Implemented in GEN004580
		# Implemented in GEN004640
		# Implemented in GEN004880
		# Implemented in GEN004900
		# Implemented in GEN004920
		# Implemented in GEN004940
		# Implemented in GEN005000
		# Implemented in GEN005360
		# Implemented in GEN005740
		# Implemented in GEN005760
		# Implemented in GEN006100
		# Implemented in GEN006120
		# Implemented in GEN006140
		# Implemented in GEN006160
		# Implemented in GEN006180
		# Implemented in GEN006200
		# Implemented in GEN006260
		# Implemented in GEN006280
		# Implemented in GEN006300
		# Implemented in GEN006320
		# Implemented in GEN006340
		# Implemented in GEN006360
		# Implemented in GEN006520
		# Implemented in GEN006620
		# Implemented in LNX00160
		# Implemented in LNX00220
		# Implemented in LNX00320
		# Implemented in LNX00340
		# Implemented in LNX00360
		# Implemented in LNX00400
		# Implemented in LNX00420
		# Implemented in LNX00440
		# Implemented in LNX00480
		# Implemented in LNX00500
		# Implemented in LNX00520
		# Implemented in LNX00580
		# Implemented in LNX00620
		# Implemented in LNX00640
		# Implemented in LNX00660

# 4.B.4.b(6)
# KickStart Actions: None

	# 4.B.4.b(6)(a)
	# KickStart Actions: None

	# 4.B.4.b(6)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT


# 4.B.4.b(7) 
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.b(7)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.b(7)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.b(8) 
	# KickStart Actions: 


# 4.B.4.b(9)
# KickStart Actions: None - PROCEDURAL REQUIREMENT


# 4.B.4.b(10) 
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.b(10)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.b(10)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

		# 4.B.4.b(10)(b)(1)
		# KickStart Actions: None - PROCEDURAL REQUIREMENT

		# 4.B.4.b(10)(b)(2)
		# KickStart Actions: None - PROCEDURAL REQUIREMENT

		# 4.B.4.b(10)(b)(3)
		# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 4.B.4.b(11) 
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.b(11)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 4.B.4.b(11)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT


##########################################################################
# Integrity System Security Features and Assurances (HIGH Integrity)

# 5.B.3.a(1)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(1)(a)
	# KickStart Actions:  None 

	# 5.B.3.a(1)(b)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(1)(c)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(1)(d)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 5.B.3.a(2)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(2)(a)
	# KickStart Actions:  None

	# 5.B.3.a(2)(b)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

		# 5.B.3.a(2)(b)(1)
		# KickStart Actions:  None - PROCEDURAL REQUIREMENT

		# 5.B.3.a(2)(b)(2)
		# KickStart Actions:  

# 5.B.3.a(3)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(3)(a)
	# KickStart Actions:  None

	# 5.B.3.a(3)(b)
	# KickStart Actions:  None

# 5.B.3.a(4)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(4)(a)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(4)(b)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 5.B.3.a(5)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(5)(a)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

		# 5.B.3.a(5)(a)(1)
		# KickStart Actions:  None - PROCEDURAL REQUIREMENT

		# 5.B.3.a(5)(a)(2)
		# KickStart Actions:  None - PROCEDURAL REQUIREMENT

		# 5.B.3.a(5)(a)(3)
		# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(5)(b)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 5.B.3.a(6)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(6)(a)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(6)(b)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(6)(c)
	# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 5.B.3.a(7)
# KickStart Actions:  None

# 5.B.3.a(8)
# KickStart Actions:  None

# 5.B.3.a(9)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 5.B.3.a(10)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 5.B.3.a(11)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

	# 5.B.3.a(11)(a)
	# KickStart Actions:  None

	# 5.B.3.a(11)(b)
	# KickStart Actions:  None

# 5.B.3.b
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 5.B.3.b(1)
# KickStart Actions:  None

# 5.B.3.b(2)
# KickStart Actions:  None

# 5.B.3.b(3)
# KickStart Actions:  None - PROCEDURAL REQUIREMENT

# 5.B.3.b(4)
# KickStart Actions: None - PROCEDURAL REQUIREMENT


###############################################################################
# Availability System Security Features and Assurances (HIGH Availability)

# 6.B.3.a(1)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.a(2)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(2)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(2)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(2)(c)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(2)(d)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.a(3)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(3)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(3)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(3)(c)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(3)(d)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.a(4)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(4)(a)
	# KickStart Actions: None

	# 6.B.3.a(4)(b)
	# KickStart Actions: None

# 6.B.3.a(5)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.a(6)
# KickStart Actions: None

# 6.B.3.a(7)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(7)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(7)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.a(7)(c)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.a(8)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.a(9)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.a(10)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.a(11)
# KickStart Actions: None

# 6.B.3.a(12)
# KickStart Actions: None

# 6.B.3.b
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.b(1)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.b(2)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.b(2)(a)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

	# 6.B.3.b(2)(b)
	# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 6.B.3.b(3)
# KickStart Actions: None - PROCEDURAL REQUIREMENT



##########################################################################
# Requirements for Interconnected Information Systems and Advanced Technologies
#

# 7.A.1.a
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.A.1.b
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.A.2
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.A.3
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.A.4
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.1.a(1)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.1.a(2)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.1.a(3)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.2.a(1)
# KickStart Actions: None

# 7.B.2.a(2)
# KickStart Actions: None

# 7.B.2.a(3)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.2.b
# KickStart Actions: None

# 7.B.2.c
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.2.d
# KickStart Actions: None

# 7.B.2.e
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.2.f
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.2.g
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.2.h
# KickStart Actions: None 
	
	# Implemented in GEN000980
	# Implemented in GEN002720
	# Implemented in GEN002740
	# Implemented in GEN002780
	# Implemented in GEN003660

# 7.B.2.i(1)
# KickStart Actions: None

	# Implemented in GEN006620

# 7.B.2.i(2)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.2.i(3)(a)
# KickStart Actions: None - DEVELOPMENT Requirement

# 7.B.2.i(3)(b)
# KickStart Actions: None - DEVELOPMENT AND PROCEDURAL REQUIREMENTS

# 7.B.2.i(4)
# KickStart Actions: None

	# Implemented in GEN000980

# 7.B.2.i(5)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.2.i(6)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.a(1)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.a(2)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.b(1)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.b(2)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.c
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.d(1)
# KickStart Actions: 

# 7.B.3.d(2)
# KickStart Actions: 

# 7.B.3.d(3)
# KickStart Actions: 

# 7.B.3.d(4)
# KickStart Actions: 

# 7.B.3.d(5)
# KickStart Actions: 

# 7.B.3.d(6)
# KickStart Actions: 

# 7.B.3.e
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.f(1)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.f(2)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.3.g
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.4.a
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.B.4.b(1)
# KickStart Actions: 

# 7.B.4.b(2)
# KickStart Actions: 

# 7.B.4.b(3)
# KickStart Actions: 

# 7.B.4.b(4)
# KickStart Actions: 

# 7.B.4.b(5)
# KickStart Actions: 

# 7.B.4.b(6)
# KickStart Actions: 
 
# 7.B.4.b(7)
# KickStart Actions: 
  
# 7.B.4.c
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.C.1.a
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.C.1.b
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.C.1.c
# KickStart Actions: 

# 7.C.2.a
# KickStart Actions: None - PROCEDURAL REQUIREMENT
 
# 7.C.2.a(1)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.C.2.a(2)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.C.2.a(3)
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.C.2.b
# KickStart Actions: None - PROCEDURAL REQUIREMENT
 
# 7.D.2.a
# KickStart Actions: None - PROCEDURAL REQUIREMENT
  
# 7.D.2.b
# KickStart Actions: None - PROCEDURAL REQUIREMENT
  
# 7.D.2.c
# KickStart Actions: None - PROCEDURAL REQUIREMENT
  
# 7.D.2.d
# KickStart Actions: None - PROCEDURAL REQUIREMENT

# 7.D.2.e
# KickStart Actions: 
 
# 7.D.3.a
# KickStart Actions: None - PROCEDURAL REQUIREMENT
 
# 7.D.3.b(1)
# KickStart Actions: None - PROCEDURAL REQUIREMENT
 
# 7.D.3.b(2)
# KickStart Actions: 

# 7.D.3.b(3)
# KickStart Actions: 

puppet -l /root/install.log.puppet /etc/puppet/manifests/site.pp

#check numbers of chvt
chvt 3
clear
echo "Please choose a root password"
passwd root
echo "Please choose a password for clipuser"
passwd clipuser
clear
chvt 7

eject


#END OF KICKSTART FILE POST SETTINGS
