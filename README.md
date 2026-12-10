# My PC Projects

Personal documentation for my desktop PC, secondary system, laptop, gaming setup, peripherals, performance measurements, and PC-related projects.

## Cliferd GG OBS stream assets

- [Open the Cliferd GG OBS assets page](./obs-assets/) — Starting Soon, Be Right Back and Stream Ending previews, plus OBS setup instructions.
- BRB layout uses a subtly blurred background and a separate sharp live-gameplay window. Configure the two Game Capture layers in OBS as described on the page.

## Main desktop PC

### Hardware

| Component | Details | Status / notes |
|---|---|---|
| CPU | AMD Ryzen 5 5600X | Current main desktop CPU |
| GPU | ASUS TUF Gaming GeForce RTX 3060 Ti OC Edition, 8GB GDDR6 | Current main GPU in the latest recorded setup |
| Motherboard | Gigabyte B550 AORUS Pro (rev. 1) | Also referred to as AORUS B550 Pro in later notes; verify exact board revision/model |
| RAM | Corsair 16GB (2 × 8GB) DDR4 3600MHz | Last confirmed installed capacity; 32GB upgrade was considered, not confirmed |
| PSU | Cooler Master MWE 1250 Gold V2, fully modular, ATX 3.0 | Previously also described as 1200W; verify label for exact rated wattage |
| Primary storage | 512GB NVMe SSD | Reported benchmark/read-speed figure of about 475; unit and test not recorded |
| Secondary storage | 240GB SSD | Used for a separate Windows / Game Pass OS setup |

### Monitors

| Monitor | Details |
|---|---|
| Acer | 27-inch, 2560 × 1440 (1440p), 180Hz |
| LG | 27-inch, 1920 × 1080 (1080p), 180Hz, G-Sync |

Exact monitor model numbers have not yet been recorded.

## Other systems

### Secondary desktop

| Component | Details |
|---|---|
| CPU | AMD Ryzen 5 3500 |
| GPU | NVIDIA GeForce RTX 2060 Super 8GB |
| Motherboard | AORUS B450 Pro |

RAM, PSU, storage, case, and cooling details are not yet recorded.

### Laptop

| Component | Details |
|---|---|
| Model | ASUS ROG Strix Scar III |
| CPU | Intel Core i7, 9th generation |
| GPU | NVIDIA GeForce RTX 2060 Laptop GPU |
| RAM | 16GB |
| Storage | 500GB |
| Notes | Battery issue previously reported |

Exact laptop SKU and storage type are not yet recorded.

## Peripherals and accessories

- Mouse: ATK MAD R+ with 8K dongle
- Additional mouse: ATK MERCURY M1
- Headset: Razer Barracuda X
- Capture card: Kreo Lynx
- Stream control: Elgato Stream Deck
- Audio: Sony S20R / S40R soundbar options have been discussed for the room setup; ownership/current model not confirmed.

## Gaming and performance goals

- Primary gaming target: 1440p (2K), aiming for around 150 FPS in competitive games.
- Power target discussed: GPU power below 100W where practical.
- Games tested or discussed: Marvel Rivals, GTA V, PUBG, Valorant, Sea of Thieves, God of War Ragnarök, and The Last of Us.
- Streaming target: 1440p at 60 FPS.
- OBS bitrate previously used/discussed: 18,000 kbps.

## Recorded power and temperature observations

These are historical measurements, not guaranteed current readings:

| Scenario / component | Recorded value |
|---|---:|
| Idle CPU power | About 36–40W |
| Idle GPU power | About 25W |
| Load CPU power (one test) | About 50W |
| Load GPU power (one test) | About 120W |
| VRM power (one test) | About 30W |
| Wall power (same test) | About 200W |
| Another load CPU reading | About 76W |
| Another load GPU reading | About 160W |
| Wall power (another test) | About 277W |
| CPU temperature under load | About 77–82°C |

Readings came from different tests and should not be combined as if they were one benchmark run. Record the game, settings, ambient temperature, sensor source, and measurement method with future results.

## Software and PC projects

- HWiNFO custom sensor work to compare CPU, GPU, and VRM power with a wall meter.
- Image Availability Checker (Vue.js): CSV export, filtering, batch testing, progress display, pause/resume, and exclusion rules.
- Excel macros for product-image workflows.
- PC gaming and streaming configuration notes (OBS, capture-card setup, display/EDID troubleshooting).
- Raspberry Pi 3 B+ media-server setup notes (Debian, OpenMediaVault, Tailscale, Jellyfin) are related homelab projects rather than desktop hardware.

## Repository structure

- `hardware/` — detailed component inventory, upgrades, and photos
- `benchmarks/` — FPS, frame times, temperatures, power, and test conditions
- `configurations/` — BIOS, GPU, Windows, game, and OBS settings
- `scripts/` — utilities and automation
- `troubleshooting/` — fixes and diagnostic notes
- `peripherals/` — monitors, input devices, audio, and capture equipment
- `homelab/` — Raspberry Pi, NAS, Jellyfin, and network notes

## Details to verify or add

- Exact motherboard model and revision printed on the board
- PSU wattage from the PSU label
- Whether RAM is still 16GB or has been upgraded to 32GB
- NVMe model and the unit/context for the reported 475 figure
- Exact monitor model numbers
- CPU cooler, case, case fans, and storage models/capacities
- Current BIOS version and GPU driver version

## Privacy and safety

Never commit passwords, API keys, license keys, private account data, serial numbers, or other secrets. Review screenshots and logs before publishing them.
