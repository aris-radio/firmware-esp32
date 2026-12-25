#!/bin/bash
# ./BUILD.sh            build with the ESP-IDF (5.0 or newer) of this terminal: ". export.sh" first
# ./BUILD.sh docker     build in a container (nothing to install)
# ./BUILD.sh emulated   the image for firmware-core/emulation/run.sh esp32s3 build-emulated
set -e
cd "$(dirname "$0")"
./lib/configure.sh
case "$1" in
docker)
    docker run --rm -v "$(cd .. && pwd)":/w -w "/w/$(basename "$PWD")" "${IDF_IMAGE:-espressif/idf:v5.4.2}" ./BUILD.sh;;
emulated)
    idf.py -B build-emulated -DARISR_EMULATED=1 build;;
*)
    idf.py -B build build
    mkdir -p bin
    OUT=$PWD/bin/arisr-heltec-v3-$(cat .version)
    (cd build && python3 -m esptool --chip esp32s3 merge_bin -o "$OUT-full.bin" @flash_args)       # from 0x0: erases the configuration
    cp build/arisr-heltec-v3.bin "$OUT-update.bin"                                                  # from 0x10000: keeps it
    cp build/arisr-heltec-v3.elf "$OUT.elf"
    ls -l bin;;
esac
