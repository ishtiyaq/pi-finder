[![Docker Image CI](https://github.com/ishtiyaq/pi-finder/actions/workflows/main.yml/badge.svg)](https://github.com/ishtiyaq/pi-finder/actions/workflows/main.yml)
[![Docker Pulls](https://img.shields.io/docker/pulls/ishtiyaq/pi-finder)](https://hub.docker.com/r/ishtiyaq/pi-finder)
[![Image Size](https://img.shields.io/docker/image-size/ishtiyaq/pi-finder/latest)](https://hub.docker.com/r/ishtiyaq/pi-finder)

# Pi-finder

A lightweight, Alpine-based Docker container for detecting Raspberry Pi devices on your local network using MAC address OUI lookup.

Matches every MAC prefix registered to Raspberry Pi, including those used by Pi 4 and Pi 5.

## Usage

```bash
docker run --rm \
  --network host \
  --cap-add NET_RAW \
  --cap-add NET_ADMIN \
  ishtiyaq/pi-finder:latest
```

### Example output

```
Looking for Raspberry Pi devices on local network...

Found 2 Raspberry Pi device(s):
-----------------------------------
  IP  : 192.168.1.10
  MAC : b8:27:eb:xx:xx:xx
  Desc: Raspberry Pi Foundation

  IP  : 192.168.1.24
  MAC : dc:a6:32:xx:xx:xx
  Desc: Raspberry Pi Trading Ltd
```

## Why `--network host` and capabilities?

`arp-scan` sends raw ARP packets to discover devices, which requires:

- `--network host` — to access the host's physical network interface (bridge/NAT modes won't see ARP traffic)
- `NET_RAW` + `NET_ADMIN` — Linux capabilities needed to craft and send raw packets

## Detected MAC prefixes

All prefixes assigned to Raspberry Pi in the [IEEE OUI registry](https://standards-oui.ieee.org/oui/oui.csv):

`B8:27:EB`, `DC:A6:32`, `E4:5F:01`, `D8:3A:DD`, `2C:CF:67`, `28:CD:C1`, `88:A2:9E`, `98:FE:54`

A prefix does not reliably identify a specific model. Other Raspberry Pi hardware, such as the Pico W, may also be listed.

## License

MIT
