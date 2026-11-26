#python the-sentinel-b.py > the-sentinel-firebird.asm
#python the-sentinel-gm1.py > the-sentinel-gma1.asm
#python the-sentinel-gma2.py > the-sentinel-gma2.asm
python the-sentinel-source.py > the-sentinel-source.asm

beebasm -i the-sentinel-source.asm -v > compile.txt

rm null.bin

crc32 gma3.unprot.bin
crc32 ../../4-reference-binaries/gma86/gma3.unprot.bin

crc32 ../../4-reference-binaries/gma86/gma4.bin
crc32 gma4.bin
