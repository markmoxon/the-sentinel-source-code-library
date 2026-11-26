#!/usr/bin/env python
#
# ******************************************************************************
#
# THE SENTINEL COMMODORE 64 CHECKSUM SCRIPT
#
# Written by Mark Moxon
#
# This script applies encryption and checksums to the compiled binaries for the
# Commodore 64 version of The Sentinel
#
# ******************************************************************************

from __future__ import print_function
import sys

argv = sys.argv
encrypt = True

for arg in argv[1:]:
    if arg == "-u":
        encrypt = False

print("The Sentinel Commodore 64 Checksum")
print("Encryption = ", encrypt)

# Load assembled gma3.unprot file

data_block = bytearray()

the_sentinel_file = open("versions/c64/3-assembled-output/gma3.unprot.bin", "rb")
data_block.extend(the_sentinel_file.read())
the_sentinel_file.close()

# Do encryption

seed = 0x7B
scramble_from = 2
scramble_to = len(data_block)

if encrypt:
    for n in range(scramble_from, scramble_to):
        data_block[n] = data_block[n] ^ seed

# Write output file for gma3

output_file = open("versions/c64/3-assembled-output/gma3.bin", "wb")
output_file.write(data_block)
output_file.close()

print("versions/c64/3-assembled-output/gma3.bin file saved")
print()
