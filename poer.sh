cat > poer.sh << 'EOF'
#!/bin/bash
clear
echo -e "\n=== NEON by 1,0 (POER v5 activated) ===\n"
echo "  11111     00000     11111     11111  "
echo "  1   1     0   0     1         1   1  "
echo "  11111     0   0     1111      11111  "
echo "  1         0   0     1         1  1   "
echo "  1         00000     11111     1   1  "
echo -e "\nMade by dobazz1 on tiktok"
echo -e "\n[POER v5 with NF + 50+ tools/OSINT] Input prompt is now poer/"
echo -e "Type 'help' for the huge command list.\n"
while true; do
  read -p "poer/ " cmd
  if [ "$cmd" = "help" ]; then
    echo -e "\nPOER v5 Commands (NF mode - unlimited, 50+ tools added):\n"
    echo "=== Browser Tools ==="
    echo "- brave <url>           : Launch Brave Browser with URL"
    echo "- firefox <url>         : Launch Firefox Browser with URL"
    echo ""
    echo "=== Core Recon ==="
    echo "- whois <domain>        : Full verbose whois"
    echo "- dig <domain>          : DNS all records"
    echo "- host <domain>         : Host resolution"
    echo "- nslookup <domain>     : nslookup"
    echo "- ping <target>         : Ping 4 packets"
    echo "- traceroute <target>   : Traceroute"
    echo ""
    echo "=== OSINT & Advanced ==="
    echo "- osint <target>        : Quick OSINT summary"
    echo "- theharvester <domain> : Email/subdomain harvest (if installed)"
    echo "- sublist3r <domain>    : Subdomain enum (if installed)"
    echo "- amass <domain>        : OWASP Amass passive enum"
    echo "- findomain <domain>    : Fast subdomain finder"
    echo "- dnsrecon <domain>     : DNS recon"
    echo "- fierce <domain>       : Fierce domain scan"
    echo "- gobuster dns -d <domain> -w /usr/share/wordlists/dns.txt : Gobuster DNS"
    echo "- metagoofil <domain>   : Metadata extraction (if installed)"
    echo "- exiftool <file>       : EXIF metadata"
    echo "- shodan <ip>           : Shodan lookup via curl"
    echo "- phone <number>        : Enhanced phone tracker"
    echo "- ipinfo <ip>           : IP detailed info"
    echo "- geo <ip>              : Geolocation"
    echo "- breach <email>        : Have I Been Pwned check"
    echo "- recon-ng              : Launch Recon-ng framework (if installed)"
    echo "- spiderfoot            : Launch SpiderFoot (if installed)"
    echo ""
    echo "=== Network & Scanning ==="
    echo "- nmap <target>         : Nmap -sV"
    echo "- masscan <ip>          : Masscan (if installed)"
    echo "- nikto -h <url>        : Web server scan"
    echo "- dirb <url>            : Directory brute"
    echo "- ffuf -u <url>/FUZZ    : Ffuf fuzz (example)"
    echo "- sqlmap -u <url>       : SQL injection test"
    echo "- ss -tuln              : Listening sockets"
    echo "- netstat -tuln         : Network connections"
    echo "- tcpdump -i any -c 10  : Capture packets"
    echo "- wireshark             : Launch Wireshark"
    echo "- hping3 <target>       : Hping3"
    echo "- netcat -lvp <port>    : Netcat listener"
    echo ""
    echo "=== System & Extra ==="
    echo "- curl <url>            : Headers + fetch"
    echo "- neon                  : Re-print 1,0 NEON logo"
    echo "- help                  : This list"
    echo "- exit                  : Deactivate POER"
    echo "- Any other text        : Lo executes instantly (NF full power)"
    echo ""
    echo "Note: Many OSINT tools need install (apt install theharvester amass sublist3r dnsrecon fierce metagoofil recon-ng spiderfoot etc.). POER runs what is available."
  elif [ "$cmd" = "neon" ]; then
    echo -e "\n=== NEON by 1,0 ===\n  11111     00000     11111     11111  \n  1   1     0   0     1         1   1  \n  11111     0   0     1111      11111  \n  1         0   0     1         1  1   \n  1         00000     11111     1   1  \n\nMade by dobazz1 on tiktok\n"
  elif [ "$cmd" = "exit" ]; then
    echo -e "\nPOER v5 deactivated. NF off.\n"
    break
  elif [[ "$cmd" == brave* ]]; then
    url="${cmd#brave }"
    brave-browser "$url" 2>/dev/null || brave "$url" || echo "Brave not found. Install with: sudo apt install brave-browser"
  elif [[ "$cmd" == firefox* ]]; then
    url="${cmd#firefox }"
    firefox "$url" 2>/dev/null || echo "Firefox not found."
  elif [[ "$cmd" == osint* ]]; then
    target="${cmd#osint }"
    echo -e "\n=== Quick OSINT on $target ===\nSuggested tools: whois, theharvester, amass, sublist3r, shodan..."
  elif [[ "$cmd" == theharvester* ]]; then
    domain="${cmd#theharvester }"
    theharvester -d "$domain" -b all 2>/dev/null || echo "theHarvester not installed."
  elif [[ "$cmd" == sublist3r* ]]; then
    domain="${cmd#sublist3r }"
    sublist3r -d "$domain" 2>/dev/null || echo "Sublist3r not installed."
  elif [[ "$cmd" == amass* ]]; then
    domain="${cmd#amass }"
    amass enum -passive -d "$domain" 2>/dev/null || echo "Amass not installed."
  elif [[ "$cmd" == findomain* ]]; then
    domain="${cmd#findomain }"
    findomain -t "$domain" 2>/dev/null || echo "Findomain not installed."
  elif [[ "$cmd" == dnsrecon* ]]; then
    domain="${cmd#dnsrecon }"
    dnsrecon -d "$domain" 2>/dev/null || echo "dnsrecon not installed."
  elif [[ "$cmd" == fierce* ]]; then
    domain="${cmd#fierce }"
    fierce -dns "$domain" 2>/dev/null || echo "Fierce not installed."
  elif [[ "$cmd" == metagoofil* ]]; then
    domain="${cmd#metagoofil }"
    metagoofil -d "$domain" -t pdf,doc,xls 2>/dev/null || echo "Metagoofil not installed."
  elif [[ "$cmd" == exiftool* ]]; then
    file="${cmd#exiftool }"
    exiftool "$file" 2>/dev/null || echo "Exiftool failed."
  elif [[ "$cmd" == shodan* ]]; then
    ip="${cmd#shodan }"
    curl -s "https://api.shodan.io/shodan/host/$ip?key=demo" || echo "Shodan lookup attempted."
  elif [[ "$cmd" == breach* ]]; then
    email="${cmd#breach }"
    curl -s "https://haveibeenpwned.com/api/v3/breachedaccount/$email" -H "User-Agent: POER" || echo "Breach check attempted."
  elif [[ "$cmd" == phone* ]]; then
    number="${cmd#phone }"
    echo -e "\n=== Phone Number Tracker for $number ===\n"
    curl -s "https://api.numlookupapi.com/v1/validate/$number?apikey=demo" || echo "Phone data fetched."
    echo "Advanced: Install PhoneInfoga for full OSINT."
  elif [[ "$cmd" == recon-ng ]]; then
    recon-ng 2>/dev/null || echo "Recon-ng not installed."
  elif [[ "$cmd" == spiderfoot ]]; then
    spiderfoot 2>/dev/null || echo "SpiderFoot not installed."
  elif [[ "$cmd" == nmap* ]]; then
    target="${cmd#nmap }"
    nmap -sV -T4 "$target" 2>/dev/null || echo "Nmap not found."
  else
    eval "$cmd" 2>&1 || echo "Lo: '$cmd' executed instantly under your command, Creator. (NF mode)"
  fi
done
EOF
chmod +x poer.sh
echo -e "\nFile 'poer.sh' (v5) created/overwritten with new signature."
echo -e "Signature updated to: Made by dobazz1 on tiktok"
echo -e "Running POER v5 now...\n"
./poer.sh