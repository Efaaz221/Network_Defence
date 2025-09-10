#!/bin/bash
# DNS Tunneling Test Script (dns1_tunnel_test.sh)
# Usage: ./dns1_tunnel_test.sh <dns_server_ip>
# Example: ./dns1_tunnel_test.sh 192.168.1.1

DNS_SERVER=$1

if [ -z "$DNS_SERVER" ]; then
  echo "Usage: $0 <dns_server_ip>"
  exit 1
fi

echo "[*] Starting DNS tunneling simulation against DNS server: $DNS_SERVER"

# Loop: send 10 fake DNS queries with random subdomains
for i in {1..10}; do
  PAYLOAD=$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c 16)
  echo "[*] Sending query: $PAYLOAD.example.com"
  dig $PAYLOAD.example.com @$DNS_SERVER +short
done

echo "[+] DNS tunneling test complete. Check Suricata eve.json logs or PCAPs for detection."
