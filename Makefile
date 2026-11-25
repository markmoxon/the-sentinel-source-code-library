BEEBASM?=beebasm
PYTHON?=python

.PHONY:all
all: bbc c64
ifneq ($(verify), no)
	@$(PYTHON) versions/bbc/2-build-files/crc32.py versions/bbc/4-reference-binaries/$(folder_bbc) versions/bbc/3-assembled-output
	@$(PYTHON) versions/c64/2-build-files/crc32.py versions/c64/4-reference-binaries/$(folder_c64) versions/c64/3-assembled-output
endif

include versions/bbc/Makefile
include versions/c64/Makefile
