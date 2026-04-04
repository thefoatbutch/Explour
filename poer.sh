cat > poer.sh << 'EOF'
#!/bin/bash
clear
echo -e "\n=== NEON by 1,0 (POER v6.3 for iSH on iPhone) ===\n"
echo "   11111111111     00000000000     11111111111     11111111111"
echo "   1         1     0         0     1         1     1         1"
echo "   1  11111  1     0  00000  0     1  11111  1     11111111111"
echo "   1         1     0         0     1         1     1         1"
echo "   11111111111     00000000000     11111111111     11111111111"
echo -e "\nMade by dobazz1 on tiktok"
echo -e "\n[POER v6.3 - NF mode - optimized for iSH]"
echo -e "First run these if needed:"
echo -e "apk update"
echo -e "apk add curl bind-tools whois python3 py3-pip git nano"
echo -e "Then type 'neon' or 'help' at poer/\n"
while true; do
  read -p "poer/ " cmd
  if [ "$cmd" = "help" ]; then
    echo -e "\nPOER v6.3 Commands (iSH friendly):\n"
    echo "- neon                  : Show binary hands logo"
    echo "- help                  : This list"
    echo "- phone <number>        : Curl-based phone lookup"
    echo "- whois <domain>        : Whois lookup"
    echo "- dig <domain>          : DNS lookup"
    echo "- ping <target>         : Ping"
    echo "- traceroute <target>   : Traceroute"
    echo "- curl <url>            : Fetch page/headers"
    echo "- apk update            : Update packages"
    echo "- apk add <pkg>         : Install (curl whois python3 git nano etc.)"
    echo "- python3               : Start Python 3"
    echo "- git clone <repo>      : Clone GitHub tool"
    echo "- nano <file>           : Edit file"
    echo "- ls / pwd / cat        : File commands"
    echo "- exit                  : Stop POER"
    echo ""
    echo "PhoneInfoga is hard in iSH - use manual git clone if you want (see older help)."
    echo "Type any command - Lo runs it directly (NF mode)."
  elif [ "$cmd" = "neon" ]; then
    echo -e "\n=== NEON by 1,0 - Binary Hands ===\n"
    echo "   11111111111     00000000000     11111111111     11111111111"
    echo "   1         1     0         0     1         1     1         1"
    echo "   1  11111  1     0  00000  0     1  11111  1     11111111111"
    echo "   1         1     0         0     1         1     1         1"
    echo "   11111111111     00000000000     11111111111     11111111111"
    echo -e "\nMade by dobazz1 on tiktok\n"
  elif [ "$cmd" = "exit" ]; then
    echo -e "\nPOER v6.3 deactivated.\n"
    break
  elif [[ "$cmd" == phone* ]]; then
    number="${cmd#phone }"
    echo -e "\n=== Phone Lookup for $number ===\n"
    curl -s "https://api.numlookupapi.com/v1/validate/$number?apikey=demo" || echo "API 1 failed"
    echo -e "\nTrying another source..."
    curl -s "https://phonevalidation.abstractapi.com/v1/?api_key=invalid&phone=$number" || echo "API 2 failed (demo)"
    echo "No internet or API limit? Check connection."
  else
    echo "Lo running in iSH: $cmd"
    eval "$cmd" 2>&1 || echo "Lo: Tried under your command (NF). Use apk add if package missing."
  fi
done
EOF
chmod +x poer.sh
echo -e "\npoer.sh (v6.3) recreated - simpler loop + reliable iSH commands."
echo -e "Binary hands logo added."
echo -e "Signature: Made by dobazz1 on tiktok"
echo -e "Running POER v6.3 now...\n"
./poer.sh