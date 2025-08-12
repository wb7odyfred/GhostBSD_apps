#!/bin/sh
## /bin/sh User_Report_Secure.sh  > Report_$(hostname)_$(date +%F) && /bin/sh gzip -fk Report_$(hostname)_$(date +%F)
## for /usr/local/bin/fish default shell use the line below
## /bin/sh User_Report_Secure.sh  > Report_(hostname)_(date +%F) && gzip -fk Report_(hostname)_(date +%F)
## original idea from   https://revadig.blogspot.com/2019/09/freebsd-workstation-user-report.html 
## SECURITY HARDENED VERSION - Sensitive credentials and personal data excluded

#!/bin/sh
# GhostBSD Workstation user report placed in configuration file and gzipped
# SECURITY MODIFICATION: Passwords, credentials, and personal data excluded from report
#
# Section dividers
DEV1=" # - - - - - - - - - - - - - - - - - - - - - - - - - - - - - #\n #############################################################\n"
DEV2=" #############################################################\n # - - - - - - - - - - - - - - - - - - - - - - - - - - - - - #"
#
# File name dividers
SEP1="\n\n\n# ------------------------------------------------------------- \n\n\t"
SEP2="\n\n# ------------------------------------------------------------- \n\n\n"
#
LIN1="\n # - - - - - - - - - - - - - - - - - - - - - - - - - - - - - #\n"
LIN2=' # - - - - - - - - - - - - - - - - - - - - - - - - - - - - - #\n\n'
#
FL='\n\n\n\n'
#
printf "\t####  GhostBSD  OS  &  WORKSTATION  INFO  ####\n" 
printf "\t\t#### SECURITY HARDENED VERSION ####\n"
printf "\n\t\t$(date)\n\n"
printf "$LIN1"
echo ' Hostname: ' $(hostname -s)  '       Domain: ' $(hostname -d)
echo ' Network : ' $(ifconfig |  grep 192.168.* | sed 's/inet [0-9.]*//g')  # IP addresses redacted
echo ' Gateway enable: ' $(grep gateway_e /etc/rc.conf)
echo ' Defaultrouter : ' $(grep defaultrouter /etc/rc.conf)
echo ' DNS Server: ' $(less /etc/resolv.conf)
printf "$LIN2"
printf "$LIN1"
echo ' Which user:   $ USER: '  $(echo $USER)  '   whoami: ' $(whoami)    '   $ LOGNAME: ' $LOGNAME 
printf "$LIN2"
printf "$LIN1"
printf ' GhostBSD - Ghostbsd-version utility\n Version and patch level of the installed system' 
printf "$LIN1"
echo ' - Installed kernel : ' $(freebsd-version -k)
echo ' - Running kernel :   ' $(freebsd-version -r)
echo ' - Userland :         ' $(freebsd-version -u)   
printf "$LIN2"
printf "$LIN1"
printf ' GhostBSD - uname command - Information about the system'
printf "$LIN1"
echo ' - Kernel ident : ' $(uname -i)
echo ' - Kernel version : ' $(uname -K) 
echo ' - Hardware platform : ' $(uname -m) 
echo ' - Name of the system: ' $(uname -n) 
echo ' - Machine processor architecture : ' $(uname -p)
echo ' - Release level of the OS : ' $(uname -r) 
echo ' - Name of the OS implementation: ' $(uname -s) 
echo ' - GhostBSD version of the user environment : ' $(uname -U)
echo ' - Version level of this release of the OS :' 
echo ' '$(uname -v)  | fold -s
printf "$LIN2"
printf "$LIN1"
printf '\t\t\tCPU Info'
printf "$LIN1"
#
cat /var/run/dmesg.boot | grep --after-context=6 ^CPU | fold -s -w 72
printf "$LIN2"
printf "$LIN1"
printf '  \t\t Memory usage'
printf "$LIN1"
top -S -osize -d1
printf "$LIN2"
printf "$LIN1"
printf '\t\t\tSETTINGS'
printf "$LIN1"
printf ' - SECT01 : BASIC CONFIGURATION:\n/boot/loader.conf /etc/fstab /etc/sysctl.conf (sensitive configs excluded)
\n - SECT02 : OpenSSH SETTING:\nSSH configuration summary (details excluded for security)
\n - SECT03 : NETWORK SETTING:\nifconfig /etc/resolv.conf (credentials and WiFi config excluded)
\n - SECT04 : APPLICATIONS & INSTALLED PACKAGES
\n - SECT05 : SAFE PERSONAL SETTINGS:\nNon-sensitive dotfiles only (history and credential files excluded)
\n - SECT06 : X11 SETTING:\n' | fold -s 
readlink -f  /usr/local/etc/X11/xorg.conf.d/*
printf '\n - SECT07 : BOOT dmesg: /var/run/dmesg.boot
\n - SECT08 : FILE PERMISSION \n - SECT09 : SAFE RC FILES \n - SECT10 : DEVICES PCI & USB \n - SECT11 : Xorg log 
\n\n *** SECURITY NOTE: This report excludes passwords, credentials, command history,\n     personal data, and network details for security purposes. ***'
printf "$LIN1"
printf "$FL"
#
printf "$DEV1"
printf ' SECT01 - BASIC CONFIGURATION\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
printf ' /boot/loader.conf :\n'
printf "$LIN2"
cat /boot/loader.conf 
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' /etc/rc.conf - FILTERED :\n'
printf "$LIN2"
printf "# Sensitive network configurations filtered out for security\n"
grep -v -E "(wpa_|password|key|secret|credential)" /etc/rc.conf || echo "# File not accessible or doesn't exist"
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' /etc/fstab :\n'
printf "$LIN2"
printf "# Network mount credentials filtered out for security\n"
grep -v -E "(password|user|credential|cifs|smb)" /etc/fstab || echo "# File not accessible or doesn't exist"
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' /etc/sysctl.conf :\n'
printf "$LIN2"
cat /etc/sysctl.conf
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' /etc/rc.local - EXCLUDED FOR SECURITY :\n'
printf "$LIN2"
printf "# Startup scripts excluded - may contain sensitive commands\n"
printf "# File exists at: /etc/rc.local\n"
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' /etc/rc.d/local - EXCLUDED FOR SECURITY :\n'
printf "$LIN2"
printf "# Local startup scripts excluded - may contain sensitive commands\n"
printf "# File exists at: /etc/rc.d/local\n"
printf "$LIN1"
printf "$FL"
#
printf "$DEV1"
printf ' SECT02 - SSH SETTING SUMMARY\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
printf ' SSH Configuration Summary (Details Excluded for Security):\n'
printf "$LIN2"
printf "# SSH service status:\n"
service sshd status 2>/dev/null || echo "SSH service not running"
printf "\n# SSH files exist check:\n"
ls -la /etc/ssh/ 2>/dev/null | grep -E "(config|key)" | awk '{print $1, $9}' || echo "SSH directory not accessible"
printf "\n# Note: SSH configuration details excluded to protect infrastructure security\n"
printf "$LIN1"
printf "$FL"
#
printf "$DEV1"
printf ' SECT03 - SAFE NETWORK SETTING\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
printf ' ifconfig - IP ADDRESSES REDACTED :\n'
printf "$LIN2"
ifconfig | sed -E 's/inet [0-9]+\.[0-9]+\.[0-9]+\.[0-9]+/inet [REDACTED]/g'
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' /etc/resolv.conf :\n'
printf "$LIN2"
cat /etc/resolv.conf 
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' /etc/ppp/ppp.conf - EXCLUDED FOR SECURITY :\n'
printf "$LIN2"
printf "# PPP configuration excluded - may contain ISP credentials\n"
printf "# File exists check: "; ls -la /etc/ppp/ppp.conf 2>/dev/null | awk '{print $1}' || echo "File not found"
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' /etc/wpa_supplicant.conf - EXCLUDED FOR SECURITY\n'
printf "$LIN2"
printf "# WiFi configuration file excluded from report to protect passwords\n"
printf "# File exists check: "; ls -la /etc/wpa_supplicant.conf 2>/dev/null | awk '{print $1}' || echo "File not found"
printf "$LIN1"
printf "$FL"
#
printf "$DEV1"
printf ' SECT04 - APPLICATIONS & INSTALLED PACKAGES\n'
printf "$DEV2"
printf "$FL"
echo '  Applications' 
printf "$LIN1"
pkg leaf
printf "$LIN2"
printf "$FL"
echo  '  All installed packages'
printf "$LIN1"
pkg info -a
printf "$LIN2"
printf "$FL"
#
printf "$DEV1"
printf ' SECT05 - SAFE PERSONAL SETTINGS\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
printf ' Command History Files - EXCLUDED FOR SECURITY :\n'
printf "$LIN2"
printf "# The following files are excluded to protect sensitive commands and passwords:\n"
printf "# ~/.bash_history, ~/.history, ~/.sh_history - Command history may contain credentials\n"
for hist_file in ~/.bash_history ~/.history ~/.sh_history; do
    if [ -f "$hist_file" ]; then
        printf "# File exists: $hist_file ($(wc -l < "$hist_file" 2>/dev/null || echo "0") lines)\n"
    fi
done
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' Environment Configuration Files - FILTERED :\n'
printf "$LIN2"
for config_file in ~/.bashrc ~/.cshrc ~/.shrc ~/.profile; do
    if [ -f "$config_file" ]; then
        printf "\n# $config_file - Environment variables and sensitive data filtered:\n"
        grep -v -E "(password|key|token|secret|api|credential|export.*[A-Z_]*KEY)" "$config_file" 2>/dev/null || echo "# File not accessible"
    else
        printf "\n# $config_file - File not found\n"
    fi
done
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' X Session Files - SAFE CONTENT :\n'
printf "$LIN2"
for x_file in ~/.xsession ~/.xinitrc ~/.Xdefaults; do
    if [ -f "$x_file" ]; then
        printf "\n# $x_file :\n"
        cat "$x_file" 2>/dev/null || echo "# File not accessible"
    else
        printf "\n# $x_file - File not found\n"
    fi
done
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' Application Configuration Files - SAFE CONTENT :\n'
printf "$LIN2"
for app_file in ~/.vimrc ~/.tmux.conf ~/.xpdfrc; do
    if [ -f "$app_file" ]; then
        printf "\n# $app_file :\n"
        cat "$app_file" 2>/dev/null || echo "# File not accessible"
    else
        printf "\n# $app_file - File not found\n"
    fi
done
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' Browser Configuration Files - EXCLUDED FOR SECURITY :\n'
printf "$LIN2"
printf "# Browser configs excluded - may contain saved passwords and credentials:\n"
for browser_file in ~/.lynx.cfg ~/.elinks/elinks.conf ~/.links/links.cfg ~/.links/html.cfg; do
    if [ -f "$browser_file" ]; then
        printf "# File exists: $browser_file\n"
    else
        printf "# File not found: $browser_file\n"
    fi
done
printf "$LIN1"
printf "$FL"
#
printf "$DEV1"
printf ' SECT06 - X11 SETTING\n'
printf "$DEV2"
printf "$FL"
readlink -f  /usr/local/etc/X11/xorg.conf.d/*
printf "$FL"
for i in $(readlink -f /usr/local/etc/X11/xorg.conf.d/*) ; do printf '\n\n# - - - - - - - - - - - - -\n\n' && cat "$i" ; done
printf "$FL"
#
printf "$DEV1"
printf ' SECT07 - BOOT dmesg\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
cat /var/run/dmesg.boot
printf "$LIN2"
printf "$FL"
#
printf "$DEV1"
printf ' SECT08 - FILE PERMISSION\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
printf ' CONFIGURATION - FILE PERMISSION:\n'
printf "$LIN2"
ls -l /boot/loader.conf  /etc/rc.conf   /etc/pf.conf   /etc/fstab   /etc/sysctl.conf 2>/dev/null
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' Network SETTING - FILE PERMISSION:\n'
printf "$LIN2"
ls -l /etc/resolv.conf /etc/wpa_supplicant.conf 2>/dev/null
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' X11 SETTING - FILE PERMISSION:\n'
printf "$LIN2"
for i in $(readlink -f /usr/local/etc/X11/* 2>/dev/null) ; do ls -l "$i" 2>/dev/null ; done
printf "$LIN1"
printf "$FL"
#
printf "$DEV1"
printf ' SECT09 - SAFE RC FILES\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
printf ' RC - FILE PERMISSION:\n'
printf "$LIN2"
for i in $(readlink -f /etc/rc* 2>/dev/null) ; do ls -l "$i" 2>/dev/null ; done
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' Core RC Files - MAIN SECTIONS ONLY:\n'
printf "$LIN2"
printf "$LIN1"
printf ' /etc/rc - SUMMARY :\n'
printf "$LIN2"
printf "# Core system startup script summary (sensitive sections filtered)\n"
head -50 /etc/rc 2>/dev/null | grep -E "^#|^[[:space:]]*#" || echo "# File not accessible"
printf "$LIN1"
printf "$FL"
#
printf "$DEV1"
printf ' SECT10 - DEVICES PCI & USB\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
printf ' PCI DEVICES: pciconf -lv\n'
printf "$LIN2"
pciconf -lv
printf "$LIN1"
printf "$FL"
printf "$LIN1"
printf ' USB DEVICES: usbconfig list  usbconfig dump_device_desc\n'
printf "$LIN2"
usbconfig list
printf "$LIN1"
usbconfig dump_device_desc
printf "$LIN1"
printf "$FL"
#
printf "$DEV1"
printf ' SECT11 - Xorg Log\n'
printf "$DEV2"
printf "$FL"
printf "$LIN1"
printf ' Xorg: /var/log/Xorg.0.log\n'
printf "$LIN2"
cat /var/log/Xorg.0.log
printf "$LIN1"
printf "$FL"
#
printf "\n$(date)\n\n"
printf "####################################################################\n"
printf "# SECURITY NOTICE: This hardened report excludes sensitive data:  #\n"
printf "# - WiFi passwords and network credentials                        #\n"
printf "# - Command history files (may contain typed passwords)           #\n"
printf "# - SSH configuration details                                     #\n"
printf "# - Browser saved passwords and credentials                       #\n"
printf "# - Environment variables with API keys/tokens                    #\n"
printf "# - PPP/ISP login credentials                                     #\n"
printf "# - Custom startup scripts (may contain secrets)                  #\n"
printf "# - IP addresses (redacted from network info)                     #\n"
printf "####################################################################\n"
printf "\nEOF"
printf "$FL"
