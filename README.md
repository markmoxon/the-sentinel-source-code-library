# Source code library for every version of The Sentinel on bbcelite.com

<details>
<summary>Links to my other software archaeology repositories</summary>
<hr>

**Elite sources:** [BBC Micro (cassette)](https://github.com/markmoxon/elite-source-code-bbc-micro-cassette) | [BBC Micro (disc)](https://github.com/markmoxon/elite-source-code-bbc-micro-disc) | [Elite Demonstration Disc](https://github.com/markmoxon/elite-demo-source-code-bbc-micro) | [Acorn Electron](https://github.com/markmoxon/elite-source-code-acorn-electron) | [6502 Second Processor](https://github.com/markmoxon/elite-source-code-6502-second-processor) | [Commodore 64](https://github.com/markmoxon/elite-source-code-commodore-64) | [Apple II](https://github.com/markmoxon/elite-source-code-apple-ii) | [BBC Master](https://github.com/markmoxon/elite-source-code-bbc-master) | [NES](https://github.com/markmoxon/elite-source-code-nes)

**Elite hacks:** [Elite-A](https://github.com/markmoxon/elite-a-source-code-bbc-micro) | [Two-player Elite](https://github.com/markmoxon/elite-two-player-6502-second-processor) | [Teletext Elite](https://github.com/markmoxon/teletext-elite) | [Elite Universe Editor](https://github.com/markmoxon/elite-universe-editor) | [Flicker-free Commodore 64 Elite](https://github.com/markmoxon/c64-elite-flicker-free) | [Elite over Econet](https://github.com/markmoxon/elite-over-econet) | [!EliteNet](https://github.com/markmoxon/elite-over-econet-acorn-archimedes)

**Elite Compendium:** [BBC Master](https://github.com/markmoxon/elite-compendium-bbc-master) | [BBC Micro](https://github.com/markmoxon/elite-compendium-bbc-micro) | [BBC Micro B+](https://github.com/markmoxon/elite-compendium-bbc-micro-b-plus) | [Acorn Electron](https://github.com/markmoxon/elite-compendium-acorn-electron) | [Commodore 64](https://github.com/markmoxon/elite-compendium-commodore-64)

**Other sources:** [Aviator (BBC Micro)](https://github.com/markmoxon/aviator-source-code-bbc-micro) | [Revs (BBC Micro)](https://github.com/markmoxon/revs-source-code-bbc-micro) | [The Sentinel (BBC Micro)](https://github.com/markmoxon/the-sentinel-source-code-bbc-micro) | [Lander (Acorn Archimedes)](https://github.com/markmoxon/lander-source-code-acorn-archimedes)

**Other repositories:** [Scripts for generating bbcelite.com](https://github.com/markmoxon/bbcelite-scripts) | [Static content for bbcelite.com](https://github.com/markmoxon/bbcelite-websites) | [Elite source code library](https://github.com/markmoxon/elite-source-code-library) | [Elite Universe Editor library](https://github.com/markmoxon/elite-universe-editor-library) | [Elite over Econet file server menu](https://github.com/markmoxon/elite-over-econet-file-server-menu) | [Revs source code library](https://github.com/markmoxon/revs-source-code-library) | [The Sentinel source code library](https://github.com/markmoxon/the-sentinel-source-code-library)

See [my profile](https://github.com/markmoxon) for more repositories to explore.
<hr>
</details>

*The Commodore 64 section of this repository is a work in progress; see the [The Sentinel source code on the Commodore 64](https://github.com/markmoxon/the-sentinel-source-code-commodore-64) for details.*

This repository contains a source code library that is used as a single source of truth when building the following repositories:

* [The Sentinel source code on the BBC Micro](https://github.com/markmoxon/the-sentinel-source-code-bbc-micro)
* [The Sentinel source code on the Commodore 64](https://github.com/markmoxon/the-sentinel-source-code-commodore-64)

It is also used when building the [thesentinel.bbcelite.com website](https://thesentinel.bbcelite.com).

For details of how the site and source code repositories are built, see the [bbcelite.com website](https://www.bbcelite.com/disassembly_websites/).

# Building The Sentinel from the library

As well as being a source code library, this repository is fully buildable in its own right, and is able to produce all variants of all the different versions of The Sentinel listed above, in exactly the same way as the repositories that it generates. The library is the core resource for managing the commentary across all the documented versions of The Sentinel, and it can be built regularly as updates are made to the commentary, to ensure that the code still compiles correctly as those changes are made.

The build process is as follows:

* A simple `make` will build the default variants for both versions of The Sentinel. This is equivalent to `make all`.

* To build a single version, add the version name to the `make` command, so `make c64` will only build the Commodore 64 version, for example.

<!--* To build a specific variant, add `variant-<version>=xxx` to the `make` command, so `make master variant-master=compact` will build the Compact variant of the BBC Master version, while `make variant-master=compact variant-6502sp=executive` will build both versions of The Sentinel, with the Master and 6502 Second Processor versions building the Compact and Executive variants respectively.-->

* To build a specific version and automatically run it in the b2 emulator, add `b2-<version>` to the `make` command, so `make bbc b2-bbc` will build and load the BBC Micro version into b2, for example.

## Acknowledgements

The Sentinel on the BBC Micro was written by Geoff Crammond and is copyright &copy; Firebird 1986.

The code on this site has been reconstructed from a disassembly of the version released on the [Play It Again Sam 6 compilation](https://bbcmicro.co.uk/game.php?id=2457).

The Sentinel on the Commodore 64 was written by Geoff Crammond and is copyright &copy; Firebird 1986.

The code on this site has been reconstructed from a disassembly of the of the Firebird GMA86 version.

The commentary is copyright &copy; Mark Moxon. Any misunderstandings or mistakes in the documentation are entirely my fault.

### A note on licences, copyright etc.

This repository is _not_ provided with a licence, and there is intentionally no `LICENSE` file provided.

According to [GitHub's licensing documentation](https://docs.github.com/en/free-pro-team@latest/github/creating-cloning-and-archiving-repositories/licensing-a-repository), this means that "the default copyright laws apply, meaning that you retain all rights to your source code and no one may reproduce, distribute, or create derivative works from your work".

The reason for this is that my commentary is intertwined with the original game code for The Sentinel, and the original game is copyright. The whole site is therefore covered by default copyright law, to ensure that this copyright is respected.

Under GitHub's rules, you have the right to read and fork this repository... but that's it. No other use is permitted, I'm afraid.

My hope is that the educational and non-profit intentions of this repository will enable it to stay hosted and available, but the original copyright holders do have the right to ask for it to be taken down, in which case I will comply without hesitation.  I do hope, though, that along with the various other disassemblies and commentaries of Firebird's games for the BBC Micro, it will remain viable.

---

Right on, Commanders!

_Mark Moxon_