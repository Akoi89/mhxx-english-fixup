# Testing the MHXX fix-up

Nothing here needs a full playthrough. A new character and the first village cover a lot; the rest is for anyone who gets further.

**Back up your save before any of this.** On a 3DS, Checkpoint or JKSM makes the backup. The fix-up changes the update, not the save format; the event content it adds is read at load time and not written back.

Install steps and file hashes are in the README, not here.

## What to report

Note the screen, the exact text, and whether a line is cut off or runs past its box, and take a screenshot (or a phone photo of the screen). Don't worry about whether it's already known.

## Where this stands

Everything below was run in Azahar on the 60 fps build. The 30 fps build was booted to the village and the Hunters Hub on a loaded save; its code differs from the 60 fps one only in the frame-rate value, so the event content was not played through again on it. On hardware, the 30 fps build was installed on an original 3DS and boots and plays (2026-12-16); the 60 fps build hasn't been run on a real 3DS yet. The full record is in `docs/AUDIT_REPORT.md`.

- **Boot.** Both builds boot to the English main menu. The 60 fps build reads "App: 60 FPS" in Azahar's status bar (the emulator's readout, not something a 3DS shows); the 30 fps one reads "App: 30 FPS" on the title screen, in the village and in the Hub.
- **Prowler tutorial.** "Prowler Training: The Basics" windows 1 to 3 read "Prowlers Rule, Hunters Drool!", "Always Check Your Supply Box!" and "The Map: Don't Leave Without It!", each over its own speech. In klark231's build window 1 was "Invalid Message".
- **Screens visited** with no cut-off, overlapping or Japanese text: new game, character creation, Bherna, Palico Scout and Board, the Hub, Guild Manager and counter dialogue, quest details and loading screens.
- **Palico equipment header** reads "Weapon", "Head", "Body" as separate words.
- **Palico Board help lines:** every one checked on screen and fits.
- **Event quests:** listed in English at the Hub counter and started without errors. On an HR 1 hunter, Low > Event lists the low-rank ones. Tested on a save that had never downloaded anything, after a reboot, and on a save that already had event content (left alone).
- **Claim Extras:** "The following bonuses were loaded:" lists all five, the Housekeeper's Claim Bonuses hands them out, and a second Claim Extras says "No bonuses available to receive."
- **Item packs:** the 6 packs were claimed in game at the Housekeeper, contents in English.

## Not yet seen

- The 60 fps build on a real 3DS, and the event content on hardware.
- Most higher-rank event quests were only seen listed, not played. The HR 4 test hunter started the three converted High-rank quests, not Capcom's own (those are untouched originals, byte-identical to a second source).
- The wider one-line help texts (see `docs/AUDIT_REPORT.md`, "Not done") on their own screens.
- The 3DS item-pack installer on a real console.
