<p align="center"><a href="https://github.com/aris-radio"><img src="https://raw.githubusercontent.com/aris-radio/.github/main/brand/banner.svg" alt="ARIS Radio. One open language for every device." width="100%"></a></p>

# firmware-esp32

ARIS on a board that you can already buy: the Heltec WiFi LoRa 32 V3, an ESP32-S3 with an SX1262. Its USB is also the port of the host: a cable is enough.

The application, the radio driver and the [port of the chip](https://github.com/aris-radio/firmware-core/tree/main/port/esp32s3) are in
[`firmware-core`](https://github.com/aris-radio/firmware-core), the protocol in [`lib-protoarisr-c`](https://github.com/aris-radio/lib-protoarisr-c). This repository holds
the limits of the board, its memory map and its build, with ESP-IDF 5.

## Load it

1. **Antenna on**, always, before power. Without it the radio may be damaged.
2. Download the file ending in `-full.bin` from the [versions](https://github.com/aris-radio/firmware-esp32/releases).
3. Connect the USB and load it from address 0:

```bash
pip install esptool
python3 -m esptool --chip esp32s3 --port /dev/ttyUSB0 write_flash 0x0 arisr-heltec-v3-v2.4.2-full.bin
```

If it does not connect: hold `PRG`, press and release `RST`, let go of `PRG`, and repeat the line.

To change to another version and keep the configuration, load the `-update.bin` from `0x10000`.

From there on, it is like any other module, on the same USB: [your first message](https://aris-radio.github.io/documentation/start/first-message.html).
The white LED says the state. The `PRG` button sends a test message to everybody.

## Build

```bash
./BUILD.sh            # with the ESP-IDF of this terminal; "./BUILD.sh docker" needs only Docker
```

`lib/configure.sh` downloads the two libraries unless they are cloned next to this repository.

To try it without a board, two at a time and with the QEMU of Espressif:

```bash
./BUILD.sh emulated && ../firmware-core/emulation/run.sh esp32s3 build-emulated
```

That emulator has no pins for the radio: the firmware reaches a model of the SX1262 through a serial port, and everything else is the same.

## Limits

| | |
|---|---|
| Longest message | 2048 bytes |
| Nodes remembered | 128 |
| Radios | 1 |
| Program | 230 KB of 1 MB |
| Configuration store | `0x9000` to `0xAFFF` |

WiFi, Bluetooth and the screen are off. [State of each part](https://aris-radio.github.io/documentation/status.html). Check the radio rules of your country before you transmit.

GPL-2.0-or-later.
