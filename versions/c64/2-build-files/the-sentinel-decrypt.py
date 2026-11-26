#!/usr/bin/env python
#
# ******************************************************************************
#
# THE SENTINEL COMMODORE 64 DECRYPTION SCRIPT
#
# Written by Mark Moxon
#
# This script removes encryption and checksums from the compiled binaries for
# the Commodore 64 version of The Sentinel
#
# Files are saved using the decrypt.bin suffix so they don't overwrite any
# existing unprot.bin files, so they can be compared if required
#
# Run this script by changing directory to the repository's root folder and
# running the script with "python 2-build-files/the-sentinel-decrypt.py"
#
# ******************************************************************************

from __future__ import print_function
import sys

print()
print("The Sentinel Commodore 64 decryption")

folder = "gma86"

# Load assembled gma3 file

data_block = bytearray()

the_sentinel_file = open("4-reference-binaries/" + folder + "/gma3.bin", "rb")
data_block.extend(the_sentinel_file.read())
the_sentinel_file.close()

print()
print("[ Read    ] 4-reference-binaries/" + folder + "/gma3.bin")

# Do decryption

seed = 0x7B
unscramble_from = 2
unscramble_to = len(data_block)

for n in range(unscramble_from, unscramble_to):
    data_block[n] = data_block[n] ^ seed

print("[ Decrypt ] 4-reference-binaries/" + folder + "/gma3.bin")

# Save decrypted file

output_file = open("4-reference-binaries/" + folder + "/gma3.decrypted.bin", "wb")
output_file.write(data_block)
output_file.close()

print("[ Save    ] 4-reference-binaries/" + folder + "/gma3.decrypted.bin")
print()
