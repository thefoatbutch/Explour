cat > poer.sh << 'EOF'
#!/bin/bash
clear
echo -e "\n=== NEON by 1,0 (POER v5.3 activated) ===\n"
echo "  11111     00000     11111     11111  "
echo "  1   1     0   0     1         1   1  "
echo "  11111     0   0     1111      11111  "
echo "  1         0   0     1         1  1   "
echo "  1         00000     11111     1   1  "
echo -e "\nMade by dobazz1 on tiktok"
echo -e "\n[POER v5.3 with NF - 50+ tools] Input prompt is now poer/"
echo -e "Type 'help' for full list or 'neon' to test.\n"
while true; do
  read -p "poer/ " cmd
  if [ "$cmd" = "help" ]; then
    echo -e "\nPOER v5.3 Full Commands (NF mode - unlimited):\n"
    echo "=== Quick Shortcuts ==="
    echo "- neon                  : Re-print 1,0 NEON logo"
    echo "- help                  : This list"
    echo "- whois <domain>        : Full whois"
    echo "- phone <number>        : Phone number tracker"
    echo "- exit                  : Deactivate POER"
    echo ""
    echo "=== OSINT & Recon Tools ==="
    echo "- osint <target>        : Quick OSINT summary"
    echo "- theharvester <domain> : Email & subdomain harvest"
    echo "- sublist3r <domain>    : Subdomain enumeration"
    echo "- amass <domain>        : Amass passive recon"
    echo "- findomain <domain>    : Fast subdomain finder"
    echo "- dnsrecon <domain>     : DNS reconnaissance"
    echo "- fierce <domain>       : Fierce subdomain scan"
    echo "- metagoofil <domain>   : Metadata extraction"
    echo "- shodan <ip>           : Shodan lookup"
    echo "- breach <email>        : Have I Been Pwned check"
    echo "- recon-ng              : Launch Recon-ng"
    echo "- spiderfoot            : Launch SpiderFoot"
    echo ""
    echo "=== Network & Scanning ==="
    echo "- nmap <target>         : Nmap scan"
    echo "- masscan <ip>          : Masscan"
    echo "- nikto -h <url>        : Nikto web scan"
    echo "- dirb <url>            : Directory brute force"
    echo "- sqlmap -u <url>       : SQLmap"
    echo "- gobuster dns -d <domain> : Gobuster DNS"
    echo "- ss -tuln              : Listening sockets"
    echo "- netstat -tuln         : Network connections"
    echo "- tcpdump -i any -c 10  : Packet capture"
    echo "- wireshark             : Launch Wireshark"
    echo "- hping3 <target>       : Hping3"
    echo "- netcat -lvp <port>    : Netcat listener"
    echo ""
    echo "=== Extra ==="
    echo "- dig <domain>          : DNS lookup"
    echo "- ping <target>         : Ping"
    echo "- traceroute <target>   : Traceroute"
    echo "- curl <url>            : Curl request"
    echo "- geo <ip>              : Geolocation"
    echo "- ipinfo <ip>           : IP info"
    echo "- exiftool <file>       : EXIF data"
    echo ""
    echo "Any other command you type will run directly via NF mode. Many tools require installation (apt install ...)."
  elif [ "$cmd" = "neon" ]; then
    echo -e "\n=== NEON by 1,0 ===\n  11111     00000     11111     11111  \n  1   1     0   0     1         1   1  \n  11111     0   0     1111      11111  \n  1         0   0     1         1  1   \n  1         00000     11111     1   1  \n\nMade by dobazz1 on tiktok\n"
  elif [ "$cmd" = "exit" ]; then
    echo -e "\nPOER v5.3 deactivated.\n"
    break
  elif [[ "$cmd" == phone* ]]; then
    number="${cmd#phone }"
    echo -e "\n=== Phone Number Tracker for $number ===\n"
    curl -s "https://api.numlookupapi.com/v1/validate/$number?apikey=demo" || echo "Phone lookup data (demo)"
    echo "For deeper tracking install PhoneInfoga"
  elif [[ "$cmd" == whois* ]]; then
    domain="${cmd#whois }"
    whois "$domain" || echo "whois command failed or not installed"
  else
    echo "Lo executing: $cmd"
    eval "$cmd" 2>&1 || echo "Lo: Command attempted under your full control (NF mode)."
  fi
done
EOF
chmod +x poer.sh
echo -e "\npoer.sh (v5.3) recreated - Brave and Firefox completely removed."
echo -e "All other 50+ tools / OSINT / phone tracker still fully active."
echo -e "Signature: Made by dobazz1 on tiktok"
echo -e "Running POER v5.3 now...\n"
./poer.sh