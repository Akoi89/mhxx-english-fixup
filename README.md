# Monster Hunter XX English patch V3.1, fix-up 1

A corrected build of klark231's English patch for the Japanese Monster Hunter Double Cross (3DS),
"MHXXFinalPatchV3.1(NoCrossplay)". The event quests
and event Palicoes are built in. What I changed and why is in [docs/AUDIT_REPORT.md](docs/AUDIT_REPORT.md).

## What you get

The fixed English update as a CIA, one per frame rate, ready to install. If you'd rather build it yourself, two
xdelta patches turn your own decrypted dump of Capcom's official update (CTR-U-AGQJ, v4.8.0) into the same
file. Either way you only need one frame rate, and the table lets you check the file you end up with.

| File | Size | SHA-256 |
|---|---:|---|
| `patches/official_v4.8.0_to_fixup1_60fps.xdelta` | 17,296,115 | 0ace6be1b7297c4f7adb645e09b57e2e034828fb974abd1349acb5509fba1790 |
| `patches/official_v4.8.0_to_fixup1_30fps.xdelta` | 17,242,291 | 96c95fb22ee2a5abfe75e55e8e73b8df09af4ed446433036c7d4ac819101a1d2 |
| `MHXX_English_V3.1_fixup1_60fps.cia` (ready to install, 60 fps as klark231's) | 40,252,352 | 9209e71fe223dbc12749ef1bfc80038b7c5d72905694e0979c5384ac52d4bad1 |
| `MHXX_English_V3.1_fixup1_30fps.cia` (ready to install, 30 fps as Capcom shipped it) | 40,252,352 | c94554a65851e8bcdc6a17d4777f71c446b95d5381f0f20422e653476a8e2697 |

The patches folder also holds `apply_patches.bat` and `xdelta3.exe` (3.2.0, Apache License 2.0, notice in
`XDELTA3-NOTICE.txt`). The optional item-pack installers, `MHXX_Item_Pack_Installer.html` (any browser) and
`MHXX_Item_Pack_Installer.3dsx` (Homebrew Launcher), are attached to the release; the HTML page is also in this repo.
The two CIAs are attached to the release as separate downloads; they aren't inside the patches zip.

Either CIA is an **update**: title 0004000E00197100, version v4224, for the Japanese game 0004000000197100.
It replaces klark231's patch, or the other frame rate, if one is installed; you don't install both. Your save isn't
touched. To change frame rate later, install the other one.

## Installing the ready-made CIA

Download one CIA from the release page: `MHXX_English_V3.1_fixup1_60fps.cia` runs at 60 fps like klark231's
patch, `MHXX_English_V3.1_fixup1_30fps.cia` at 30 fps as Capcom shipped it. Only the 30 fps one has been tried on a
real 3DS so far. Check its SHA-256 against the table above: in PowerShell run `Get-FileHash <file>`, or in cmd
`certutil -hashfile <file> SHA256`. You need the Japanese base game; Capcom's update doesn't need to be installed,
since this file is that update with the fixes in it, and it replaces the update if it's there. Install it with FBI on a 3DS, or File > Install
CIA in Azahar/Citra. That's all; the patch steps below are only for building the same file yourself.

## Applying the patch (optional, builds the same CIA)

If you build it yourself instead, the Japanese base game and Capcom's official update (title 0004000E00197100, v4.8.0, shown as
Ver. 1.4.0 in game) must already be installed on your 3DS, because the dump comes from the installed update.
Extract the download first, and keep `apply_patches.bat`, `xdelta3.exe` and both `.xdelta` files together in the
`patches` folder. The `.bat` is Windows only.

> **Dump the official update as an encrypted CIA and decrypt it on the PC.**
> - In GodMode9, build a CIA of the update title (0004000E00197100) with **Build CIA (legit)**, not Build CIA
>   (standard), which decrypts while it builds. Don't decrypt or trim it there. Copy it to your computer and
>   decrypt it with Batch CIA 3DS Decryptor.
> - GodMode9's own "decrypt" or "trim" give a file of the right size with different bytes, and the patch fails
>   on it; decrypting that file again on the PC doesn't fix it. A matching file size proves nothing.
> - Your decrypted file's hash won't match anyone else's (the decryptor writes random header bytes and the
>   ticket is per console). The patch is built to ignore those bytes, and it was tested on separate decrypts and
>   on copies with the header randomised.

**The easy way:** drag the decrypted update onto `patches/apply_patches.bat`. It asks for 60 or 30 fps, runs the
bundled `xdelta3.exe` and writes the fixed `.cia` into the `patches` folder.

**By hand,** open a command prompt in the `patches` folder (xdelta3 3.1 or newer; the bundled `xdelta3.exe` is 3.2.0):

```
xdelta3 -d -s "<your decrypted update>.cia" official_v4.8.0_to_fixup1_60fps.xdelta MHXX_English_V3.1_fixup1_60fps.cia
```

Use the 30fps patch for the 30 fps file. The result must match the hash above. To check it, in PowerShell run
`Get-FileHash MHXX_English_V3.1_fixup1_60fps.cia` (SHA256 is the default), or in cmd run
`certutil -hashfile MHXX_English_V3.1_fixup1_60fps.cia SHA256`. "Target window checksum
mismatch" means the source isn't that exact file, or was dumped the wrong way. Then install the CIA like any
update: FBI on a 3DS, or File > Install CIA in Azahar/Citra.

## Event quests and event Palicoes

Built in, nothing to do. Capcom's 180 Japanese event quests in English, plus the 4 that only came
out on Switch, are at the Hunters Hub quest counter under Event, and up to 50 event Palicoes wait in the
Palico Scout's list (Palico Ranch > Meowstress > Hire a Special Palico).

## The 6 item packs (optional)

These have to be written into your save once. On a 3DS, put `MHXX_Item_Pack_Installer.3dsx` in the
SD card's `/3ds/` folder, start it from the Homebrew Launcher and press A (it backs up your save
first). On a PC or phone, open `MHXX_Item_Pack_Installer.html`, pick your save's `system` and
`system_backup`, press Run and put the downloaded files back. Then claim them in game: Your House >
Housekeeper > Downloadable Content > Claim Items. Full steps are in the item-pack part of [INSTALL.txt](INSTALL.txt).

[TESTING.md](TESTING.md) says what has been checked.

## What the fix-up changes

See [RELEASE_NOTES.md](RELEASE_NOTES.md) for what changed and the version history.

## Known problems

- Tested in Azahar, and the 30 fps build boots and plays on an original 3DS. The 60 fps build hasn't been checked on
  hardware yet.
- The electronic manual stays Japanese (it is in the base game, which an update can't replace).
- Nintendo has closed 3DS online play, so online features don't work with any version.
- The Palico Scout list holds 50. Sunsnug and Caligold from Claim Extras share it, so claiming those first leaves room for 48 event Palicoes.
- Blademaster and Gunner armour can't be mixed any more. klark231's patch allowed it; this build puts back Capcom's rule. Loading a save that already wears a mixed set hasn't been tested.

## Credits

klark231 for the original English patch, Capcom for the official English text from Monster Hunter
Generations Ultimate, FurkanM7 for the preserved event-quest save, and SilverJolteon for the
MHXX/MHGU Save Manager whose Palico data the Palico Scout list uses.

The tooling was written with LLM assistance (Claude, through Claude Code). Most of what ships is Capcom's English from Generations Ultimate and klark231's port of it.
Claude compared the text with the Japanese and with Capcom's Switch release, worked out the code changes,
and drafted the few lines that have no official English: the StreetPass prompt, two online Hub notices,
the item pack names and the 33 Japan-only event Palicoes, which Gemini checked as well. I directed the
work and decided what went in.
