# Build files for the Commodore 64 version of The Sentinel

This folder contains support scripts for building the Commodore 64 version of The Sentinel.

* [crc32.py](crc32.py) calculates checksums during the verify stage and compares the results with the relevant binaries in the [4-reference-binaries](../4-reference-binaries) folder

* [the-sentinel-checksum.py](the-sentinel-checksum.py) adds checksums and encryption to the assembled output

* [the-sentinel-decrypt.py](the-sentinel-decrypt.py) decrypts an encrypted game binary by doing the opposite to the the-sentinel-checksum.py script (this is not used in the build process, but is useful when trying to decrypt any new releases that might be found)

It also contains the `make.exe` executable for Windows, plus the required DLL files.

---

_Mark Moxon_