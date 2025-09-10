# 🛡️ Network Defense Toolkit: Firewall + IDS/IPS Bootcamp Project

## 📖 Overview
This project demonstrates **practical network defense** using pfSense, Snort/Suricata, and VLAN segmentation.  
Three attacks were launched (Port Scan, SYN Flood/DDoS, DNS Tunneling) from Kali against Metasploitable, defended by pfSense and Suricata.  

The repository contains:
- Firewall/IDS rules
- Config snippets
- Packet captures (PCAPs)
- Logs (eve.json, pfSense)
- Screenshots
- A short demo video and presentation

---

## ⚙️ Lab Setup
- **Hypervisor**: VMware / VirtualBox
- **Machines**:
  - pfSense (Gateway/Firewall)
  - Kali Linux (Attacker)
  - Metasploitable (Victim)
- **Network Topology**:  
  ![Network Topology](docs/network_topology.png)

---

## 🚨 Defenses Implemented

### 1. Port Scan Defense (pfSense Firewall)
- **Attack**: `nmap -sS <target>`
- **Defense**: pfSense rule to block SYN scans
- **Evidence**:  
  - Before: [PCAP](evidence/portscan/before_scan.pcap)  
  - After: [PCAP](evidence/portscan/after_rule.pcap)  
  - [Firewall Logs](evidence/portscan/firewall_logs.txt)  

---

### 2. SYN Flood / DDoS Defense (Suricata)
- **Attack**: `hping3 -S --flood -p 80 <target>`
- **Defense**: Suricata rule with thresholds to detect SYN flood
- **Evidence**:  
  - Alerts: [eve.json](evidence/syn_flood/eve.json)  
  - [Detection Screenshot](evidence/syn_flood/suricata_alerts.png)  

---

### 3. DNS Tunneling Defense + VLAN Segmentation
- **Attack**: DNS tunneling payload from attacker
- **Defense**:  
  - Suricata DNS rule  
  - VLAN isolation via pfSense
- **Evidence**:  
  - [PCAP](evidence/dns_tunneling/dns_tunnel_test.pcap)  
  - [VLAN Config](configs/vlan_config.txt)  
  - [Suricata Alerts](evidence/dns_tunneling/suricata_dns_alerts.json)  

---

## 📂 Repository Contents
- `configs/` → pfSense + Suricata rules/configs  
- `evidence/` → PCAPs, logs, screenshots (before/after)  
- `docs/` → Presentation slides, topology diagram, demo video link  
- `baseline/` → System + firewall baselines before defenses  
- `scripts/` → Test automation (optional)  

---

## 🎥 Demo
- **Video**: [Demo Link](docs/demo_video_link.txt)  
  (≤30 seconds: Attack → Rule → Detection/Block)  

---

## 📊 Slides
- [5-Slide Presentation](docs/slides.pdf)

---

## 📝 Reproduce Steps
1. Clone repo:  
   ```bash
   git clone <your-repo-link>
