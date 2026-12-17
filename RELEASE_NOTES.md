# Monster Hunter XX English patch V3.1, fix-up 1

A corrected build of klark231's English patch for the Japanese Monster Hunter Double Cross (3DS), "MHXXFinalPatchV3.1(NoCrossplay)", released as a ready-to-install update CIA and as two xdelta patches for Capcom's official update v4.8.0, one per frame rate. The README says how to install it. The English is klark231's port of Capcom's official Monster Hunter Generations Ultimate text; this build fixes problems found in it. The full account, with every count, is `docs/AUDIT_REPORT.md`.

## What this build fixes

- **Tutorials out of order.** Every Prowler tutorial showed each title and speech one step late, starting with "Invalid Message", and the Beast section was missing. The lines are back where the Japanese puts them, with the official Beast lines restored. The hunting instructor's lines were misaligned the same way and are realigned by meaning.
- **Placeholders and leftover Japanese.** The Courier Felyne's StreetPass prompt was six literal "*Untranslated*" lines. Japanese leftovers (a stray タイムアップ, ギルドマネージャー, and counters after numbers in some menus) are gone.
- **Letters the 3DS font can't draw.** Some names kept accented letters the game font doesn't have (Bug Appétit, Coup de Grâce and so on), which drew as gaps. They are plain letters now.
- **Many smaller translation slips, judged against the Japanese.** Lines that drifted from Capcom's text for no 3DS reason were put back or corrected by hand: the Bow tutorial had R and X swapped, every weapon tutorial had lost its Valor/Aerial page, and event quests had dozens of typos.
- **Menu labels.** The Palico equipment header read "WeaponHead Bod"; it reads as three words now. Labels on Character Creation that were invisible are white.
- **The title** reads "Generations Ultimate" everywhere, matching klark231's logo.
- **Event quests and event Palicoes built in.** Capcom's 180 Japanese event quests in English, the 4 that only came out on Switch, and up to 50 event Palicoes appear without editing the save.
- **Claim Extras** gives its bonuses without saves from the other five games.
- **A choice of 60 or 30 fps,** and Blademaster and Gunner armour no longer mix, as in Capcom's release.
- **Optional item packs:** the 6 downloadable item packs can be written into the save with the browser page or the 3DS homebrew installer.

## Not fixed, known

- The electronic manual stays Japanese. It is in the base game, which an update can't replace.
- Some one-line help texts are wider than any Japanese line in their file, most of them Capcom's own wording. None has been seen clipping, and every Palico Board help line was checked on screen and fits.
- Nintendo has closed 3DS online play, so online features don't work with any version.
- The Palico Scout list holds 50. Sunsnug and Caligold from Claim Extras share it, so claiming those first leaves room for 48 event Palicoes.
- Blademaster and Gunner armour can't be mixed any more. klark231's patch allowed it; this build puts back Capcom's rule. Loading a save that already wears a mixed set hasn't been tested.

## Testing

Tested in Azahar; the 30 fps build also boots and plays on an original 3DS. The 60 fps build hasn't been checked on hardware yet. `TESTING.md` has what has been seen.

## Version history

- **fix-up 1**: the first public release, everything above.

## Files

- `MHXX_English_V3.1_fixup1_60fps.cia` and `MHXX_English_V3.1_fixup1_30fps.cia`, the fixed update, ready to install (pick one)
- `patches/official_v4.8.0_to_fixup1_60fps.xdelta` and `patches/official_v4.8.0_to_fixup1_30fps.xdelta`
- `patches/apply_patches.bat` and `patches/xdelta3.exe` (3.2.0, Apache License 2.0, notice in `patches/XDELTA3-NOTICE.txt`)
- `MHXX_Item_Pack_Installer.html` and `MHXX_Item_Pack_Installer.3dsx` (optional item packs)
- `README.md` for the steps and hashes, `INSTALL.txt` for the patch route in plain text, `TESTING.md` for what has been checked, `docs/AUDIT_REPORT.md` for the full record

## Credits

klark231 for the original English patch, Capcom for the official English text from Monster Hunter Generations Ultimate, FurkanM7 for the preserved event-quest save, and SilverJolteon for the MHXX/MHGU Save Manager whose Palico data the Palico Scout list uses.

The tooling was written with LLM assistance (Claude, through Claude Code); the README says what that covers.
