# SAMAY Lobby — Prototype 0.1

The first blockout is exported as `SAMAY-Lobby-Prototype.schem` (Sponge schematic v2).

## Prototype contents
- Footprint: 128 × 128 blocks.
- Vertical size: 48 blocks.
- Floating-island foundation with a tapered underside.
- Concentric neon plaza rings.
- Central tower / landmark.
- Four color-coded gate frames at the cardinal directions.
- Small information kiosks and perimeter light pylons.
- Palette: deepslate, polished blackstone, concrete, stained glass, and sea lanterns.

## Placement
The schematic local center is (64, *, 64). The plaza walking surface is at local Y=11; player feet should be at local Y=12.

For a centered world placement, paste the schematic with its local corner at world coordinate (-64, 100, -64). This puts the plaza center at world X=0, Z=0 and the player spawn point at approximately (0, 112, 0).

## Import notes
1. Use a WorldEdit build compatible with the target Minecraft server version.
2. Copy the schematic into the WorldEdit schematics folder.
3. Load it with `//schem load SAMAY-Lobby-Prototype`.
4. Position the paste origin at (-64, 100, -64), then paste with air skipped (`//paste -a`).
5. Inspect the result before setting the permanent server spawn.

The schematic is an architectural greybox, not the finished lobby. It establishes the island, circulation, central landmark, and four gates. Next iterations will add SAMAY lettering, proper portal interiors, labels, richer skyline details, and spawn / navigation polish.

## Compatibility
The schematic uses Sponge v2 NBT and common vanilla block states. Confirm the installed WorldEdit version supports the target Minecraft release before importing. Do not expose a test backend directly to the public internet.
