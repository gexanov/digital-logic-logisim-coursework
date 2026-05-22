CDM-8 Game of Life bundle
=========================

Included:
- life_cdm8.asm      : source for a 4x4 Conway Game of Life program for CDM-8
- life_cdm8_rom.hex  : ROM image in Logisim v2.0 raw format
- cdm8_life_wrapper.circ : minimal Logisim wrapper project that references official CdM-8 project as an external library

What is implemented on CDM-8
----------------------------
The CPU program performs the substantive Life logic:
- reads current generation from RAM addresses 0x80..0x8F
- sums valid neighbors for each of the 16 cells
- applies Conway's rules in software
- writes next generation to 0x90..0x9F
- copies next generation back to current generation
- mirrors the board to display-mapped addresses 0x20..0x2F

This is the intended "50%+ logic on CDM-8" split: transition logic is software on the processor; the surrounding circuit is only glue / visualization.

Memory map used by the program
------------------------------
- 0x80..0x8F : current generation (16 one-byte cells)
- 0x90..0x9F : next generation (16 one-byte cells)
- 0x20..0x2F : display mirror (write-only from the CPU side)

Seed pattern
------------
Initial live cells are a 3-cell horizontal blinker on row 1:
- (1,0), (1,1), (1,2)

How to use
----------
1. Download the official processor circuit mentioned in the repo README and place it next to cdm8_life_wrapper.circ with the name:
   CdM-8-mark5-full.circ
2. Open cdm8_life_wrapper.circ in Logisim / Logisim-evolution.
3. Open the ROM component contents and load life_cdm8_rom.hex.
4. Use the imported CDM-8 top-level symbol from the external library.
5. Wire the imported CPU according to the reference project / docs if you want a fully executable top-level circuit.

Important note
--------------
I generated the software payload fully, but the wrapper project is intentionally conservative because the official CPU symbol and exact pin layout come from the imported external library file. The safest path is:
- keep the official CdM-8 project unchanged,
- place this ROM image into its code memory,
- then add the display / RAM mapping in your top-level according to the imported symbol in your Logisim version.

ROM statistics
--------------
Program size: 1297 bytes
Entry point : 0x0000
Main loop   : 0x00be
