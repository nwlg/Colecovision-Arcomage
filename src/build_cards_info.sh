#!/bin/sh
../sjasm/sjasm cardsdatafile.asm
dd if=cardsdata.bin of=arcomage_cardsinfo.bin bs=1 skip=49152
../pletter/pletter arcomage_cardsinfo.bin ./binary_data/arcomage_cardsinfo.pletter.bin
rm arcomage_cardsinfo.bin cardsdata.bin

