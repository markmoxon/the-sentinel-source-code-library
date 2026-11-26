#python the-sentinel-b.py > the-sentinel-firebird.asm
python the-sentinel-gm1.py > the-sentinel-gm1.asm
#python the-sentinel-gma2.py > the-sentinel-gma2.asm
#python the-sentinel-source.py > the-sentinel-source.asm

beebasm -i the-sentinel-gm1.asm -v > compile.txt
crc32 null.bin

#crc32 TheSentinel.bin
crc32 ../../4-reference-binaries/gma86/gm1.bin
