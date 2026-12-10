# PC Hardware & Setup Inventory

This document collects the PC hardware and related setup details recorded so far. Items marked **Confirm** are incomplete, changed over time, or may be historical; update them before treating them as current.

## 1. Main desktop PC

| Component | Recorded details | Status |
|---|---|---|
| CPU | AMD Ryzen 5 5600X | Recorded |
| GPU | ASUS TUF Gaming GeForce RTX 3060 Ti OC Edition, 8GB GDDR6 | Recorded; later considered upgrading |
| Motherboard | Gigabyte B550 AORUS Pro (revision 1) / later referred to as AORUS B550 Pro | Confirm exact model and revision |
| RAM | Corsair 2 × 8GB (16GB) DDR4-3600 | Recorded baseline; 32GB DDR4-3600 upgrade was considered, confirm whether completed |
| PSU | Cooler Master MWE 1250 Gold V2, fully modular, ATX 3.0 | Recorded |
| NVMe | 512GB NVMe drive | Recorded; exact model and measured speed need confirmation |
| SSD | 240GB SSD used for a Windows/Game Pass setup | Recorded; confirm current use |
| CPU cooler | Not recorded | To add |
| Case / fans | Not recorded | To add |

### Main desktop goals and tuning notes

- Target: competitive gaming at 2560 × 1440 (1440p), aiming for around 150 FPS where practical.
- Interested in keeping GPU power consumption below 100W when possible.
- Games tested or discussed include Marvel Rivals, GTA V, PUBG, Valorant, Sea of Thieves, God of War Ragnarök, and The Last of Us.
- Recorded load observations from different tests:
  - CPU around 50W with GPU around 120W and VRM around 30W; wall meter around 200W.
  - Another test: CPU around 76W, GPU around 160W; wall meter around 277W.
  - CPU temperatures reported around 77–82°C.
- These are historical observations from different tests, not guaranteed current readings. Record the game, settings, FPS, ambient temperature, and measurement method with future benchmarks.

## 2. Monitors

| Monitor | Recorded details | Status |
|---|---|---|
| Acer | 27-inch, 1440p, 180Hz | Recorded; exact model unknown |
| LG | 27-inch, 1080p, 180Hz, G-Sync | Recorded; exact model unknown |

## 3. Secondary desktop PC

| Component | Recorded details | Status |
|---|---|---|
| CPU | AMD Ryzen 5 3500 | Recorded |
| GPU | NVIDIA GeForce RTX 2060 Super, 8GB | Recorded |
| Motherboard | AORUS B450 Pro | Recorded |
| RAM / storage / PSU / case | Not recorded | To add |

## 4. Laptop

| Component | Recorded details | Status |
|---|---|---|
| Model | ASUS ROG Strix Scar III | Recorded |
| CPU | Intel Core i7, 9th generation | Recorded; exact SKU unknown |
| GPU | NVIDIA GeForce RTX 2060 Laptop GPU | Recorded |
| RAM | 16GB | Recorded |
| Storage | 500GB | Recorded; drive type/model unknown |
| Battery | Battery issue previously reported | Check current condition |

## 5. Gaming and streaming equipment

- Capture card: Kreo Lynx (recorded as not supporting passthrough).
- Streaming software: OBS preferred; Streamlabs was previously noted to provide better video quality in some tests.
- Stream target discussed: 1440p at 60 FPS.
- OBS bitrate previously used/discussed: 18,000 kbps.
- Elgato Stream Deck.
- Headset: Razer Barracuda X.
- Mice: ATK MAD R+ (8K dongle) and ATK MERCURY M1.
- A separate microphone was considered for longer streaming sessions; exact model not recorded.

## 6. Network and home media setup

- Main router: TP-Link Archer AX23.
- Internet connection: BSNL, with a DBC modem mentioned.
- Media server: Raspberry Pi 3 B+ running Debian Trixie, OpenMediaVault, Tailscale, and Jellyfin.
- An HDD connected to the Pi was previously measured at approximately 23 MB/s.
- Remote Jellyfin playback over Tailscale had previously been limited on an iPhone.

## 7. Upgrade and troubleshooting history

- Previous GPU: RTX 2060 Super; main desktop was later upgraded to the RTX 3060 Ti.
- Considered selling the RTX 3060 Ti to upgrade, with a budget of up to ₹20,000 at the time.
- RAM upgrade from 16GB to 32GB DDR4-3600 was considered; completion is unconfirmed.
- CPU PBO/PPT tuning and CPU/GPU/VRM power measurement were explored.
- OBS capture, EDID, cloned-display, and black-screen issues were investigated.

## 8. Details to verify or add

- Exact motherboard model and revision.
- Whether the main PC currently has 16GB or 32GB RAM.
- RAM kit model and timings.
- Exact NVMe and SATA SSD models.
- CPU cooler, case, and fan configuration.
- Exact Acer and LG monitor model numbers.
- Current GPU (confirm whether the RTX 3060 Ti is still installed).
- Laptop's exact i7 model and current battery status.
- Capture card, microphone, and audio equipment model details.

## 9. Privacy note

Do not commit Windows product keys, passwords, API tokens, Wi-Fi passwords, serial numbers, or other private account/device identifiers.
