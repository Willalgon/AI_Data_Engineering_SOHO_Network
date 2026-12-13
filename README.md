# SOHO Network Design for an AI & Data Engineering Lab

Guillermo Álvarez González · Southern Utah University · CYBR 2500: Data Communications and Networking · Gary Wallace · December 13, 2026

Final report (PDF): [report/SOHO_GuillermoAlvarez.pdf](report/SOHO_GuillermoAlvarez.pdf) · Interactive 3D model: <https://willalgon.github.io/AI_Data_Engineering_SOHO_Network/>

## Repository structure

```text
├── README.md                          Project report (this page)
├── docs/
│   └── index.html                     Interactive 3D network model (GitHub Pages)
└── report/
    ├── SOHO_GuillermoAlvarez.pdf      Final report in APA format (budget workbook embedded)
    ├── SOHO_Budget.xlsx               Budget workbook with linked Summary tab
    └── figures/                       Topology diagrams and lab screenshots
```

# Executive Summary

In this project we will design a SOHO Network for an AI & Data Engineering Lab, a company in charge of software development, datasets preparation and AI model experimentation and Data Analysis.

First of all I created the GitHub repository. You can have access to it through the following link: [github_repo](https://github.com/Willalgon/AI_Data_Engineering_SOHO_Network)

# Network Design

## Physical Connection

1. Street / ISP – ONT (ONT-01)
2. ONT – Firewall OPNsense WAN (FW-01)
3. Firewall OPNsense – Main Switch (SW-01)
4. Main Switch – Other equipment:
    - a. PC-01…PC-04 ;
    - b. NAS-01
    - c. PRN-01
    - d. SW-02
    - e. AP-01 to provide wireless coverage for tablets (TAB-01), phones (MOB-01), Laptops (LT-01, LT-02, LT-03) and devices without a wired connection.

![Physical Network Topology](report/figures/fig01_physical_topology.jpeg)

## Networks

| VLAN | NAME | NETWORK | GATEWAY |
|:-----------------:|:-----------------:|:-----------------:|:-----------------:|
| 10 | Management | 192.168.10.0/24 | 192.168.10.1 |
| 20 | Staff | 192.168.20.0/24 | 192.168.20.1 |
| 30 | Servers | 192.168.30.0/24 | 192.168.30.1 |
| 40 | Printer | 192.168.40.0/24 | 192.168.40.1 |
| 50 | Guest | 192.168.50.0/24 | 192.168.50.1 |
| 60 | AI-Lab | 192.168.60.0/24 | 192.168.60.1 |

*Table: Networks*

/24: each network has 256 IPv4 addresses, although some of them are reserved for network identification and broadcast.

![Logical Network Topology (VLANs)](report/figures/fig02_logical_topology.jpeg)

## 3D Network Model

An interactive 3D model of the whole network was created. Clicking a device shows its model, operating system, VLAN and IP address, and clicking a VLAN in the legend isolates it from the rest of the network. The model can be opened in any web browser at: <https://willalgon.github.io/AI_Data_Engineering_SOHO_Network/>

## Devices connected to Ethernet or Wi-fi

| VLAN | Wired Devices (Ethernet) | Wireless Devices (Wi-Fi) |
|:----------------------:|:----------------------:|:----------------------:|
| 10 - MANAGEMENT | Management interfaces of SW-01, SW-02 and AP-01 | - |
| 20 - STAFF | PC-01, PC-04 | LT-01, LT-03, TAB-01, MOB-01 |
| 30 - SERVERS | NAS-01 | - |
| 40 - PRINTERS | PRN-01 | - |
| 50 - GUESTS | - | Guest devices |
| 60 - AI LAB | PC-02, PC-03 | LT-02 |

*Table: Devices connected to Ethernet or Wi-fi*

- **FW-01**: default gateway for all the six VLANs
- **SW-01**: connects wired devices and distributes VLAN traffic
- **SW-02**: additional Ethernet ports and connects SW-01 with AP-01
- **AP-01:** provides wireless connectivity and maps each Wi-Fi network (SSID) to its VLAN.

## Device IP Address

- Mask: 255.255.255.0
- 256 addresses per network
- 254 usable addresses
- Gateway: .1 address of each network

| RANGE | USAGE |
|:------------------------------:|:------------------------------:|
| .1 | FW-01 Gateway |
| .2 - .49 | Addresses for infrastructures and servers |
| .50 - .99 | DHCP for specific devices |
| .100 - .199 | DHCP for clients |
| .200 - .254 | Future expansions |

*Table: IP Address Ranges*

| Device | IP Address | Type |
|:----------------------:|:----------------------:|:----------------------:|
| FW-01 | 192.168.10.1 | Gateway |
| SW-01 | 192.168.10.2 | Static |
| SW-02 | 192.168.10.3 | Static |
| AP-01 | 192.168.10.4 | Static |

*Table: VLAN 10 - MANAGEMENT*

| Device | IP Address | Type |
|:----------------------:|:----------------------:|:----------------------:|
| FW-01 | 192.168.20.1 | Gateway |
| PC-01 | 192.168.20.50 | DHCP Reservation |
| PC-04 | 192.168.20.51 | DHCP Reservation |
| LT-01 | DHCP | Dynamic |
| LT-03 | DHCP | Dynamic |
| TAB-01 | DHCP | Dynamic |
| MOB-01 | DHCP | Dynamic |

*Table: VLAN 20 - STAFF*

| Device | IP Address | Type |
|:----------------------:|:----------------------:|:----------------------:|
| FW-01 | 192.168.30.1 | Gateway |
| NAS-01 | 192.168.30.10 | Static |

*Table: VLAN 30 - SERVERS*

| Device | IP Address | Type |
|:----------------------:|:----------------------:|:----------------------:|
| FW-01 | 192.168.40.1 | Gateway |
| PRN-01 | 192.168.40.10 | Static |

*Table: VLAN 40 - PRINTERS*

| Device | IP Address | Type |
|:----------------------:|:----------------------:|:----------------------:|
| FW-01 | 192.168.50.1 | Gateway |
| Guest Devices | 192.168.50.100-199 | Dynamic DHCP |

*Table: VLAN 50 - GUEST*

| Device | IP Address | Type |
|:----------------------:|:----------------------:|:----------------------:|
| FW-01 | 192.168.60.1 | Gateway |
| PC-02 | 192.168.60.50 | DHCP Reservation |
| PC-03 | 192.168.60.51 | DHCP Reservation |
| LT-02 | DHCP | Dynamic |

*Table: VLAN 60 - AI LAB*

The DNS will be the gateway address for each VLAN (DNS Resolver in OPNsense)

**Static IP:** we configure the specific IP in the device

**DHCP Reservation**: OPNsense reserves a specific IP according to its MAC address.

**Dynamic DHCP**: OPNsense automatically assigns an IP address available in its range.

# Device Inventory and Legend

| ID | EQUIPMENT | Description |
|:----------------------:|:----------------------:|:----------------------:|
| PC-01 | Basic Windows desktop for Office | Administrative stuff |
| PC-02 | High-performance Windows desktop | demanding applications and AI-related tasks |
| PC-03 | Linux desktop | Linux-based tools |
| PC-04 | Macintosh desktop | macOS applications and productivity |
| LT-01 | Basic Windows laptop | laptop for office work and mobility |
| LT-02 | Windows gaming/high-performance laptop | Gaming and high-performance laptop |
| LT-03 | Macintosh laptop | Apple computer for macOS productivity |
| TAB-01 | Tablet | Wireless device for mobile access |
| MOB-01 | Smartphone | Wireless mobile communication |
| PRN-01 | Network printer | Shared network printer for authorized user |
| FW-01 | Router/firewall | Connects networks, provides routing, NAT and security rules |
| SW-01 | Main managed switch | wired connectivity and VLAN distribution |
| SW-02 | Additional managed switch | additional Ethernet ports |
| AP-01 | Wi-Fi access point | wireless connectivity |
| NAS-01 | Network-attached storage (NAS) | files and backups |
| ONT-01 | ISP fiber termination equipment (ONT) | Connects internal network with the ISP fiber connection |
| UPS-01 | Uninterruptible power supply (UPS) | temporary power during electrical interruptions |

*Table: Device Inventory and Legend*

# Detailed Device Specifications and Where to Order

## AI Lab Budget

### Desktops

| ID | Model and Specifications | Supplier | Unit Price | Qty | Line total | Source |
|:--------|:-------------------------------------|:-----------|:---------|:---:|:---------|:---------|
| PC-01 | Dell OptiPlex 7020 SFF, Intel Core i5-14500, 8GB DDR5, 256GB NVMe, Windows 11 Pro 64-bi | Dell | \$849.45 | 1 | \$849.45 | [Dell](https://www.dell.com/en-us/shop/desktop-computers/optiplex-small-form-factor/spd/optiplex-7020-small-ff/gctoo7020sffus_vp) |
| PC-02 | Lenovo ThinkStation P3 Tower Gen 2, Intel Core Ultra 9 285, NVIDIA RTX 2000 Ada 16GB, 32GB DDR5, 2TB SSD, Windows 11 Pro 64-bit | Newegg | \$3,869.99 | 1 | \$3,869.99 | [Newegg](https://www.newegg.com/p/1VK-0003-1SVW7) |
| PC-03 | Lenovo ThinkStation P3 Gen 2 30HT004RUS, Intel Core Ultra 5 235, 16GB DDR5, 512GB SSD, Ubuntu Desktop 64-bit installed | SHI | \$1,854.00 | 1 | \$1,854.00 | [SHI](https://www.shidirect.com/shop/search/hardware/computers-and-tablets/desktops-and-workstations) |
| PC-04 | Apple iMac 24-inch M6, 10-core CPU/GPU, 16GB unified memory, 256GB SSD, macOS | Apple | \$1,499.00 | 1 | \$1,499.00 | [Apple](https://www.apple.com/shop/buy-mac/imac) |

*Table: Desktops*

### Laptops

| ID | Model and Specifications | Supplier | Unit Price | Qty | Line total | Source |
|:--------|:-------------------------------------|:-----------|:---------|:---:|:---------|:---------|
| LT-01 | HP ProBook 460 G11, Intel Core Ultra 5 125U, 16GB RAM, 256GB SSD, 16-inch display, Windows 11 64-bit | Best Buy | \$1,114.13 | 1 | \$1,114.13 | [Best Buy](https://www.bestbuy.com/product/hp-probook-460-g11-16-touchscreen-notebook-wuxga-intel-core-ultra-5-series-1-125u-16-gb-256-gb-ssd-pike-pike-silver-aluminum/J3YH85K45L) |
| LT-02 | Lenovo Legion Pro 5 Gen 10, AMD Ryzen 9 9955HX, NVIDIA RTX 5060, 16GB DDR5, 1TB SSD, Windows 11 64-bit | Newegg | \$2,039.99 | 1 | \$2,039.99 | [Newegg](https://www.newegg.com/lenovo-16-inches-led-9955hx-nvidia-geforce-rtx-5060-ssd-ssd-1-tb-hdd-eclipse-black/p/1TS-000E-1EF57) |
| LT-03 | Apple MacBook Air 15-inch M5, 10-core CPU/GPU, 16GB unified memory, 512GB SSD, macOS | Apple | \$1,499.00 | 1 | \$1,499.00 | [Apple](https://www.apple.com/us/shop/product/MDVH4LL/A) |

*Table: Laptops*

### Network Equipment

| ID | Model and Specifications | Supplier | Unit Price | Qty | Line total | Source |
|:--------|:-------------------------------------|:-----------|:---------|:---:|:---------|:---------|
| FW-01 | Protectli Vault Pro VP4630e, Intel Core i3-10110U, 6× 2.5GbE, 16GB DDR4 RAM, 500GB NVMe SSD | Protectli | \$659.54 | 1 | \$659.54 | [Protectil](https://protectli.com/product/vp4630e/) |
| SW-01 | TP-Link JetStream TL-SG3428XMP, 24× Gigabit PoE+ ports, 4× 10GbE SFP+ ports, 384W PoE budget, managed | B&H Photo | \$599.99 | 1 | \$599.99 | [B&H](https://www.bhphotovideo.com/c/product/1637609-REG/tp_link_tl_sg3428xmp_jetstream_24_port_gigabit_and.html) |
| SW-02 | TP-Link JetStream TL-SG2210MP, 10-port managed Gigabit switch, 8× PoE+ ports, 2× SFP | B&H Photo | \$189.99 | 1 | \$189.99 | [B&H](https://www.bhphotovideo.com/c/product/1636440-REG/tp_link_tl_sg2210mp_jetstream_10_port_gigabit_smart.html) |
| AP-01 | TP-Link Omada EAP670 V2, AX5400 Wi-Fi 6, dual-band, 2.5GbE PoE+ | B&H Photo | \$129.99 | 1 | \$129.99 | [B&H](https://www.bhphotovideo.com/c/buy/wireless-wifi-access-points/ci/9903) |
| NAS-01 | Synology DS925+ 4-bay NAS, 4× 8TB NAS HDDs, 32TB raw capacity, additional RAM and NVMe cache | B&H Photo | \$3,809.92 | 1 | \$3,809.92 | [B&H](https://www.bhphotovideo.com/c/product/1959931-REG/synology_32tb_ds925_4_bay_nas.html) |
| PRN-01 | Brother MFC-L5915DW monochrome laser multifunction printer, up to 50ppm, Gigabit Ethernet and Wi-Fi | Brother | \$589.99 | 1 | \$589.99 | [Brother](https://www.brother-usa.com/products/mfcl5915dw) |
| ONT-01 | ISP-provided fiber Optical Network Terminal, exact model assigned by provider | ISP | \$0.00 | 1 | \$0.00 | ISP |
| UPS-01 | APC Smart-UPS SMT1500C, 1500VA class, 1000W output, battery backup | B&H Photo | \$714.99 | 1 | \$714.99 | [B&H](https://www.bhphotovideo.com/c/product/1959931-REG/synology_32tb_ds925_4_bay_nas.html) |
| TAB-01 | Apple iPad 11-inch A16, 128GB, Wi-Fi | Apple / Best Buy | \$449.00 | 1 | \$449.00 | [Best Buy](https://www.bestbuy.com/product/apple-11-inch-ipad-a16-chip-with-wi-fi-128gb-silver/JJGCQG39VG) |
| MOB-01 | Google Pixel 11, 256GB, unlocked, Android | Google / Best Buy | \$699.00 | 1 | \$699.00 | [Best Buy](https://www.bestbuy.com/product/google-pixel-11-256gb-unlocked-obsidian/6684444) |

*Table: Network Equipment*

### Software

| ID | Model and Specifications | Supplier | Unit Price | Qty | Line total | Source |
|:--------|:-------------------------------------|:-----------|:---------|:---:|:---------|:---------|
| SW-LIC-01 | Microsoft 365 Business Premium, annual subscription per user | Microsoft | \$264.00 | 7 | \$1,848.00 | [Microsoft](https://www.microsoft.com/en-us/microsoft-365/business/microsoft-365-business-premium) |
| SW-LIC-02 | Adobe Lightroom for Teams, annual plan billed monthly, 1TB cloud storage | Adobe | \$455.88 | 1 | \$455.88 | [Adobe](https://www.adobe.com/products/photoshop-lightroom/plans) |
| SW-OS-01 | OPNsense Community Edition, firewall operating system | OPNsense | \$0.00 | 1 | \$0.00 | [OPNsense](https://opnsense.org/get-started/) |
| SW-OS-02 | Ubuntu Desktop 64-bit, LTS, for PC-03 | Canonical | \$0.00 | 1 | \$0.00 | [Ubuntu](https://ubuntu.com/download/desktop) |
| SW-OS-03 | Windows 11 Pro 64-bit OEM, bundled with compatible PCs and LT-01 | Microsoft / Hardware vendors | \$0.00 | 3 | \$0.00 | [Microsoft](https://www.microsoft.com/windows) |
| SW-OS-04 | Windows 11 Home 64-bit OEM, bundled with LT-02 | Lenovo | \$0.00 | 1 | \$0.00 | [Lenovo](https://www.lenovo.com/) |
| SW-OS-05 | macOS, included with PC-04 and LT-03 | Apple | \$0.00 | 2 | \$0.00 | [Apple](https://www.apple.com/macos/) |
| SW-APP-01 | Synology DiskStation Manager (DSM), NAS operating system | Synology | \$0.00 | 1 | \$0.00 | [Synology](https://www.synology.com/en-us/dsm) |
| SW-APP-02 | TP-Link Omada Software Controller | TP-Link | \$0.00 | 1 | \$0.00 | [TP-Link](https://www.tp-link.com/us/omada-sdn/) |

*Table: Software*

# Configuration

## Simulation Environment

First of all I check my computer's characteristics for run the correct VM with the command \*\*lscpu; free -h; df -h / \*\* for linux

My results are:

1. **CPU**\
   Intel Core i7-13620H\
   10 cores / 16 threads VT-x compatible up to 4.9 GHz

2. **RAM**\
   15 GiB

3. **Storage**\
   500 GB

## Firewall Policy

| SOURCE | DESTINATION | POLICY | REASON |
|:-----------------:|:-----------------:|:-----------------:|:-----------------:|
| VLANs | FW-01 (DNS/DHCP) | Allow | Network configuration and name resolution |
| STAFF | Internet | Allow | Employee productivity |
| STAFF | NAS-01 | Allow | Shared files and Datasets |
| STAFF | PRN-01 | Allow | Printing |
| AI LAB | Internet | Allow | Software Updates and developement |
| AI LAB | NAS-01 | Allow | Datasets and Models |
| GUEST | Internal Networks | Block | Protect and confidential internal resources |
| GUEST | Internet | Allow | Internet access |
| Non-Admin VLANs | MANAGEMENT | Block | Protect Network infrastructure |
| Authorised Administrator | MANAGEMENT | Allow | Network Administration |
| AI Lab | PRN-01 | Block | For limiting lateral movements |

*Table: Firewall Policy*

**Default Policy:** all inter VLAN traffic is blocked by default unless permitted by a firewall rule.

## Virtual Box with OPNsense

We start to configure the Virtual Machine

- Name: OPNsense-FW01
- Type: BSD
- Version: FreeBSD (64-bit)
- ISO: OPNsense-26.7-dvd-amd64.iso (downloaded)
- RAM: 4096 MB
- CPUs: 2
- Virtual Disk: 20 GB

<ins>Configuration</ins>:

| Adapter | VirtualBox Connection | AI Lab Network |
|:----------------------:|:----------------------:|:----------------------:|
| 1 | NAT | WAN / Internet |
| 2 | Internal Network | MANAGEMENT |
| 3 | Internal Network | STAFF |
| 4 | Internal Network | SERVERS |
| 5 | Internal Network | PRINTERS |
| 6 | Internal Network | GUEST |
| 7 | Internal Network | AI LAB |

*Table: VirtualBox Network Adapters*

![Adapter 1](report/figures/fig03_vbox_adapter1.png)

![Adapter 2](report/figures/fig04_vbox_adapter2.png)

![Adapter 3](report/figures/fig05_vbox_adapter3.png)

![Adapter 4](report/figures/fig06_vbox_adapter4.png)

\*\* Virtual Box doesn't show more than 4 adapters in this window. We will add the rest of them from Ubuntu

<ins>Command in Linux terminal:</ins>

```bash
VBoxManage modifyvm "OPNsense-FW01" \
  --nic5=intnet \
  --intnet5="PRINTER" \
  --nic-type5=82540EM \
  --nic-promisc5=deny \
  --cable-connected5=on \
  --nic6=intnet \
  --intnet6="GUESTS" \
  --nic-type6=82540EM \
  --nic-promisc6=deny \
  --cable-connected6=on \
  --nic7=intnet \
  --intnet7="AI LAB" \
  --nic-type7=82540EM \
  --nic-promisc7=deny \
  --cable-connected7=on
```

<ins>We check if it is ready:</ins>

```bash
VBoxManage showvminfo "OPNsense-FW01" | grep -E 'NIC [1-7]:'
```

![VBoxManage Output: NICs 1–7](report/figures/fig07_vboxmanage_nics.png)

## Network addressing plan

| Network | Interface | Firewall address | subnet |
|:-----------------|:-----------------|:-----------------|:-----------------|
| MANAGEMENT | LAN (em1) | 192.168.10.1 | /24 |
| STAFF | OPT1 (em2) | 192.168.20.1 | /24 |
| SERVERS | OPT2 (em3) | 192.168.30.1 | /24 |
| PRINTER | OPT3 (em4) | 192.168.40.1 | /24 |
| GUESTS | OPT4 (em5) | 192.168.50.1 | /24 |
| AI LAB | OPT5 (em6) | 192.168.60.1 | /24 |
| WAN | em0 | Dynamic DHCP | VirtualBox NAT |

*Table: Network addressing plan*

After configuring all the IP addresses in the OPNsense Virtual Machine, we install the ISO of Ubuntu.

I installed the ISO *ubuntu-26.04.1-desktop-amd64.iso*

After installing the iso, we create a new virtual machine in my VirtualBox (with the Ubuntu ISO) to simulate the network connecting it to the OPNsense VM.

![Ubuntu VM: Manual IPv4 Configuration](report/figures/fig08_ubuntu_manual_ip.png)

We ping the conexión with OPNsense in our ubuntu VM terminal:

![Ping From the Ubuntu VM to OPNsense](report/figures/fig09_ping_opnsense.png)

We access to the web interface with *https://192.168.10.1*

![OPNsense Web Interface Login](report/figures/fig10_opnsense_login.png)

We can see our interfaces:

![OPNsense Interfaces](report/figures/fig11_opnsense_interfaces.png)

Now we change the names of these interfaces in the description field:

![Interfaces: Assignments](report/figures/fig12_interfaces_assignments.png)

## Next Step: DHCP Configuration

The configuration we want:

| NETWORK | DHCP |
|:-------------------------------|:-------------------------------|
| MANAGEMENT | Deactivated |
| STAFF | 192.168.20.100–192.168.20.199 |
| SERVERS | Deactivated |
| PRINTER | Deactivated |
| GUESTS | 192.168.50.100–192.168.50.199 |
| AI LAB | 192.168.60.100–192.168.60.199 |

*Table: DHCP Configuration*

We will use Dnsmasq

![Services: Dnsmasq DNS & DHCP — DHCP Ranges](report/figures/fig13_dnsmasq_dhcp_ranges.png)

![Interfaces: Overview](report/figures/fig14_interfaces_overview.png)

We configure the DNS:

![Services: Unbound DNS: General](report/figures/fig15_unbound_dns.png)

## Firewall Rules

We configure GUESTS and STAFF

**STAFF (Firewall - Rules)**

- Action: Pass
- Interface: STAFF
- Direction: In
- TCP/IP Version: IPv4
- Protocol: Any
- Source: STAFF net
- Destination: Any
- Description: Allow STAFF network traffic
- Log: Activado

**GUESTS (Firewall - Rules)**

<ins>Rule 1</ins> (Allow DNS)

- Action: Pass
- Interface: GUESTS
- Direction: In
- TCP/IP Version: IPv4
- Protocol: TCP/UDP
- Source: GUESTS net
- Destination: This Firewall
- Destination port: 53 (DNS)
- Description: Allow GUEST DNS to firewall

<ins>Rule 2</ins> (Block Internal Networks)

- Action: Block
- Interface: GUESTS
- Direction: In
- TCP/IP Version: IPv4
- Protocol: Any
- Source: GUESTS net
- Destination: PRIVATE_NETWORKS
- Description: Block GUEST access to internal networks
- Log: Activado

<ins>Rule 3</ins> (Allow Internet)

- Action: Pass
- Interface: GUESTS
- Direction: In
- TCP/IP Version: IPv4
- Protocol: Any
- Source: GUESTS net
- Destination: Any
- Description: Allow GUEST Internet access

## Connectivity Tests

![With Adapter 1 = STAFF](report/figures/fig16_test_staff.png)

![With Adapter 1 = GUESTS](report/figures/fig17_test_guests.png)

With *ping -c 4 192.168.20.1* We don't receive an ARP response either, because GUESTS should not access to STAFF.

Both GUESTS and STAFF networks have access to the internet

### With Adapter 1 = MANAGEMENT

![MANAGEMENT Connectivity](report/figures/fig18_test_management.png)

![OPNsense Version](report/figures/fig19_opnsense_firmware.png)

![Overview Interfaces](report/figures/fig20_interfaces_overview_final.png)

![Dnsmasq (DHCP and DNS) — General](report/figures/fig21_dnsmasq_general.png)

![Dnsmasq (DHCP and DNS) — DHCP](report/figures/fig22_dnsmasq_dhcp.png)

![Firewall: PRIVATES_NETWORKS (All Internal Networks)](report/figures/fig23_firewall_aliases.png)

## Security and Backup Strategy

Network security in the AI Lab is an important thing. Our network is divided into 6 Virtual LANs: MANAGEMENT, STAFF, SERVERS, PRINTERS, GUESTS, and AI LAB. This separation reduces communication devices and helps protect company resources.

OPNsense acts as the main router and firewall. It control bound traffic using firewall rules, NAT and access restrictions. STAFF and GUESTS have access to the internet while the GUESTS network is designed to be isolated of the rest of the WLANs (internal resources). Wireless Access is provided through separate SSIDs for each appropriate VLANs using WPA3 security.

The NAS provides centralized file storage and supports the company's backups. Important files and datasets should be backed up regularly. 2 copies of the data, stored on two different types of media.

The OPNsense configuration has to be stored too, regularly and stored securely.  Operating systems and network devices must receive security updates. Finally the UPS provides temporary power to the firewall, switches and NAS during electrical interruptions, allowing safe shutdown if it is necessary.

# Budget Spreadsheet

The budget workbook [SOHO_Budget.xlsx](report/SOHO_Budget.xlsx) is also embedded in the PDF report. It has a Summary tab and four support tabs: Desktops, Laptops, Network Equipment and Software. Each support tab lists the devices with their unit price, quantity and line total, and ends with a SUBTOTAL row. In the Summary tab, every subtotal is a formula linked to the SUBTOTAL row of its support tab, and every category name is a link that opens that tab.

| Category | Linked to | Subtotal (USD) |
|:-------------------------|:-------------------------|:-------------------------|
| Desktops | `=Desktops!F6` | \$8,072.44 |
| Laptops | `=Laptops!F5` | \$4,653.12 |
| Network Equipment | `='Network Equipment'!F12` | \$7,842.41 |
| Software | `=Software!F11` | \$2,303.88 |
| **GRAND TOTAL** | `=SUM(C2:C5)` | **\$22,871.85** |

*Table: Summary*


# Written Justification

As I am working as a AI and Machine Learning assistant in the AI and ML laboratory of the university, when I knew I had to do this project I thought about relate a SOHO network with my job network environment. After reviewing the instructions, I defined the devices and networks I thought were the most necessary ones.

In our lab, we work with a lot of confidential data, AI models, private Software, printers, 3D printers, and other kind of engineering devices. We have a great LAN, which is not isolated between different VLANs. After the data communications and networking topics I learnt in this course, I thought configured an imaginary lab, as the one we have in SUU, but distributed with VLANs, would be a really good possibility for learning and application to a real networking environment.

**Router/Firewall (FW-01).** A Protectli Vault Pro VP4630e running OPNsense was chosen instead of a consumer router because the firewall is the most important security device of the network (we also have one in the lab). This is the Default Gateway of all the six VLANs, so it must handle inter VLAN routing, NAT, DHCP (Dnsmasq), DNS (Unbound) and six ports. OPNsense is open source and as I have VirtualBox in my Linux (UBUNTU 22), I thought it was one of the best ideas launching it with with in this environment. OPNsense receives security updates and allows aliases as PRIVATE_NETWORKS and interface rules that we tested in the Virtual Lab, so the same configuration can be moved to the real Hardware.

**Main managed switch (SW-01).** The TP-Link JetStream TL-SG3428XMP was chosen because a managed switch is required to manage VLANs with 802.1Q tagging.

**Additional switch (SW-02)**. We added another switch (TP-Link JetStream TL-SG2210MP) required by the project. We didn't really need it, but in my opinion is not a bad option because allows to expand the network in a future. It is also managed so the VLAN trunk continues from SW-01 to the access point.

**Wireless access point (AP-01)**: The TP-Link Omada EAP670 V2 was chosen because it supports Wi-Fi 6 on two bands which gives good speed for laptops, the tablet and the phone working at the same time. It can broadcast several SSIDs and connect each one to its VLAN (STAFF, GUESTS and AI LAB) with WPA3 security so wireless guests stay isolated from the internal network like wirde devices.

**Network-attached-storage (NAS-01)**: the NAS with 8TB drives was chosen because the AI lab works with large dataset and trained weights from the AI models that must be shared netween STAFF and AI LAB users.

**Uninterruptible power supply (UPS-01)**: The APC Smart-UPS SMT1500C was chosen to keep the firewall and the switches and the NAS working when there is an electrical problem. It gives us time to shut down the devices.

**ISP fiber termination (ONT-01)**: The ONT is given by the Internet provider, so we don't need to buy it. It is the first device of the network where the fiber arrives, and it is connected to the WAN port of the firewall

**Desktops (PC-01 to PC-04)**: We chose desktops for different type of work. PC-01 (Dell OptiPlex 7020) is a basic Windows computer for office and administrative tasks (so we don't need a powerful one). PC-02 (Lenovo ThinkStation P3 Tower) is the computer with an NVIDIA GPU for heavy applications and for AI tasks. PC-03 is the Linux desktop with Ubuntu LTS, because in the lab we use a lot of Linux tools. PC-04 is a mac for the people who work with maCOS. All of them are connected by cable because it is faster than Wi-Fi.

**Laptops (LT-01 to LT-03)**: The laptops are for the people who need to move around the lab. LT-01 (HP ProBook 460) is a basic laptop for office work. LT-02 (Lenovo Legion Pro 5) is the gaming laptop required by the project, and  it is very powerful so I also put it in the AI LAB VLAN for AI tests. LT-03 is a MacBook Air for macOS users.

**Tablet (TAB-01) and phone (MOB-01)**: We chose an iPad and a Google Pixel to have one Apple device and one Android device connected to the WiFi. Both are in the STAFF VLAN, so they have the same firewall rules as the other staff devices.

**Printer (PRN-01)**: The Brother MFC-L5915DW was chosen because it is fast, it can print, scan and copy, and it has an Ethernet port (It is similar to the one I have in my house). It has its own VLAN because printers are not updated very often and they can be a security risk. Only STAFF can print, the AI LAB is blocked.

**Software**: We chose Microsoft 365 for the office work and Adobe Lightroom. OPNsense, Ubuntu, Synology DSM and the Omada Controller are free, and Windows and macOS come with the computers, so we only pay for the licenses we really need.
