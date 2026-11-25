BEEBASM?=beebasm
PYTHON?=python

# A make command with no arguments will build the Play It Again Sam 6
# variant with crc32 verification of the game binaries
#
# Optional arguments for the make command are:
#
#   variant=<release>   Build the specified variant:
#
#                         sam6 (default)
#
#   verify=no           Disable crc32 verification of the game binaries
#
# So, for example:
#
#   make variant=sam6 verify=no
#
# will build the Play It Again Sam 6 variant with no crc32 verification

variant-number_bbc=1
folder_bbc=sam6
suffix_bbc=-sam6

.PHONY:bbc
bbc:
	echo _VARIANT=$(variant-number_bbc) > versions/bbc/1-source-files/main-sources/the-sentinel-build-options.asm
	$(BEEBASM) -i versions/bbc/1-source-files/main-sources/the-sentinel-source.asm -v > versions/bbc/3-assembled-output/compile.txt
	$(BEEBASM) -i versions/bbc/1-source-files/main-sources/the-sentinel-disc.asm -do versions/bbc/5-compiled-game-discs/the-sentinel$(suffix_bbc).ssd -opt 3 -title "The Sentinel"
ifneq ($(verify), no)
	@$(PYTHON) versions/bbc/2-build-files/crc32.py versions/bbc/4-reference-binaries/$(folder_bbc) versions/bbc/3-assembled-output
endif

.PHONY:b2-bbc
b2-bbc:
	curl -G "http://localhost:48075/reset/b2"
	curl -H "Content-Type:application/binary" --upload-file "versions/bbc/5-compiled-game-discs/the-sentinel$(suffix_bbc).ssd" "http://localhost:48075/run/b2?name=sentinel$(suffix_bbc).ssd"
