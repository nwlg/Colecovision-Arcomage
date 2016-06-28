#!/bin/sh
../sjasm/sjasm cardsdatafile.asm
dd if=cardsdata.bin of=arcomage_cardsinfo.bin bs=1 skip=32768
../pletter/pletter arcomage_cardsinfo.bin ./binary_data/arcomage_cardsinfo.pletter.bin
rm arcomage_cardsinfo.bin cardsdata.bin

../sjasm/sjasm sprites.asm
../pletter/pletter sprites.bin ./binary_data/sprites.bin.pletter
rm sprites.bin


