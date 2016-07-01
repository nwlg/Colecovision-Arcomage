#!/bin/sh
sjasm arcomage_coleco.asm
#printf '\0' | dd of=arcomage_coleco.rom bs=1 seek=49024 count=1 conv=notrunc
#printf '\1' | dd of=arcomage_coleco.rom bs=1 seek=65408 count=1 conv=notrunc
