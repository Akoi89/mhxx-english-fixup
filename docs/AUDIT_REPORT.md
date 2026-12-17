# MHXX 3DS English patch (klark231 "Final Patch V3.1, No Crossplay") vs official Switch English

Audit date 2026-10-02. Compared file: `MHXXFinalPatchV3.1(NoCrossplay).cia` (update title 0004000E00197100, v4224).
References: the Japanese game and Capcom's official update v4.8.0, decrypted on the PC and the English text files of the Switch
release of Monster Hunter Generations Ultimate (under `nativeNX/eng`).

## Short answer

Mostly a careful job. Of 73,640 text lines the patched game loads, 69,444 (94.3%) are Capcom's Switch
English byte for byte, 1,738 more differ only in line breaks, and most of the remaining edits are sensible 3DS
adaptations. The porter did real work: "Left Stick" became "Circle Pad", "+ Button" became "START",
Hunter Arts instructions were rewritten for the Touch Screen, button icons were scaled down
(`<SIZE 28>` to `<SIZE 12>`), "Generations Ultimate" became "Double Cross", save prompts talk about the SD card,
and 581 lines that Switch blanks as "DUMMY" (Japan-only event quests, collab armour) were translated.

What they got wrong is a handful of real defects plus many smaller slips, fixed in this build (see below).

## Defects found and fixed

1. **Prowler tutorials out of order, Beast section missing** (`arc/tutorial/common.arc`, tutoMsg130301 to 130307).
   The porter deleted the "Support Bias: Beast" title and speech from every Prowler tutorial and padded two
   "Invalid Message" lines at the top. Every title and speech before that point shows one step late:
   the first tutorial screen says "Invalid Message", and the Japanese "サポート傾向：ボマー" (Support Bias: Bomber)
   screen showed "Support Bias: Healing". In 130303 and 130306 they did not pad, so those two files are two
   lines shorter than the game expects. Fixed by putting each line back at the index the Japanese uses,
   reusing the porter's 3DS-adapted wording, and restoring the official Beast lines. 186 lines changed.
   Control: 130308, which the porter got right, comes out of the same process unchanged.
2. **Hunting instructor (npc_015) lines 3 to 19 misaligned.** Switch inserted extra "Control Types" lines, and the
   porter copied by position. Example: Japanese line 16 is the instructor asking whether you want more detail on
   Styles and Arts ("それぞれの狩猟スタイルや狩技について、もっと詳しく知りたい、だと？"), but the patch showed
   "from the Item Box at your house or the Prep Area." Realigned by meaning (17 lines).
3. **Courier Felyne (npc_008) lines 21 to 26 were literal "*Untranslated 1/6*" to "*Untranslated 6/6*".**
   This is the 3DS-only StreetPass re-registration prompt. Four lines repeat lines the porter had already
   translated (same Japanese), one is an official Switch line, and two are new short lines in the same voice.
4. **Seven Japanese leftovers**: a stray "タイムアップ" after an event quest's fail condition, "ギルドマネージャー"
   for Guild Manager, and the counters 個/回 shown after numbers in the DLC, armour shop and Palico menus
   (Switch uses a space).
5. **Characters the 3DS font cannot draw.** The game font has no accented letters. The porter stripped most
   accents but missed 24 (Bug Appétit, Coup de Grâce, Gáe Bulg, Gríðr, Anaïtis, Cœur, Meunière and so on),
   plus a € sign and two broken bytes in "voila" (npc_129/130). These drew as gaps. Folded to plain letters;
   € became $ (the Japanese has ＄).
6. **GuildCardMsg's last string has no terminator** in all three copies, so the game reads past the end of
   "Completed Ex.SP Quest". Fixed by the rebuild.
7. **Porter edits judged against the Japanese.** 456 lines differ from Switch for no obvious 3DS reason. Each was
   judged against the Japanese: 280 kept as the porter had them (good 3DS wording, XX-only content, accent strips),
   152 put back to Capcom's Switch line, 21 corrected by hand, 3 left alone (small-monster swaps in event quests with
   no Japanese to check). Notable errors:
   - Bow tutorial had R and X swapped. The Japanese says hold Ｒ to charge, aim with Ｘ, release Ｒ to fire.
   - Every weapon tutorial lost the XX-only Valor/Aerial style page that the Japanese has.
   - Save transfer notes said things "will not be carried over" where the Japanese says only partly (一部しか),
     and one dropped three of five items from its list.
   - A fishing tutorial page ("move the float with the Circle Pad") was dropped instead of adapted.
   - About 45 typos and dropped words in event quests (Lagiarcus, Blangoga, dont't, "Rward", "SD car").
   - Energy Charge III described as Tier II; a Palico Board line talking about the Trader.
8. **Tag order.** 12 lines put a page break before closing a colour (`<PAGE></COL>`), and some restored Switch lines
   do too. The Japanese never does this, so all of them now close the colour first. Display is unchanged.
9. **Palico equipment list header.** Seen in game: the column titles read "WeaponHead Body" with the last
   letter of "Body" cut off, because the layout was made for one kanji per column (武器, 頭, 胴). All three are now
   narrowed with the game's own size tag (`<SIZE 9>`), as Capcom does for "Charge" in the weapon controls.
   Checked in game: "Weapon", "Head", "Body" read as separate words at the same size and height. "Weapon" is
   shared text (commonmsg), so it is the same smaller size wherever the game uses it, about the width of 武器.
10. **Game name.** The porter called the game "Monster Hunter Double Cross" in the text, while their title logo
   says Generations Ultimate. Following the logo, the text now uses Capcom's English names: "Monster Hunter
   Generations Ultimate", and "Monster Hunter Generations" for the previous game (the porter's "Monster Hunter
   Cross"). 37 lines changed, re-broken where the longer name made a line wider; every one is no wider than the
   widest line the porter already ships in the same file. Item names ending in "XX" are Capcom's own and stay.

## Checked and fine

- Line counts: every patched text file has the line count and labels the Japanese game expects (after fix 1).
- npc_721 and npc_805 looked shifted by position but are correctly aligned by meaning (Switch inserted blocks).
- Images: every interface texture the game still loads from the Japanese base is language-neutral (map overlays
  with area numbers, ending art, guild card backgrounds, an English "WARNING" banner). The only Japanese lettering
  left is on Japan-only collab guild card backgrounds (Baki and similar), which have no official English.
- Nothing changed in the fixed build except text entries, three copies of the quest list table (`quest_group`,
  see Event quests) and two code instructions (the frame rate value in the 30 fps build, and the event-quest
  signature check). All images, layouts and sounds are byte-identical to the shipped patch.
- Monster intro titles: the 3DS intro shows a kanji epithet line (雌火竜) above the monster's name line, which is
  already English ("Rathian"). Switch's epithet line just repeats the name, so the porter blanked it for normal
  monsters (avoiding "Rathian / Rathian") and wrote "Dreadqueen", "Deadeye" and so on for deviants. Sensible; kept.
- Audio: Switch has language-specific copies of the meat-cooking and Poogie jingles. Comparing the audio data
  itself, only "So tasty!" (`jouzu`) is a separate English recording, and the porter already brought it over.
  The burnt, rare and raw clips and the cooking tune are the same sound bytes in Switch's English and the 3DS
  Japanese, so there is nothing to bring over.
- Content versus Switch: the monster files are identical. The weapon and armour lists are the same length, and the
  3DS has extra Japan-only collab gear Switch dropped. Switch-only text is its HD credits, its save-transfer app and
  a Switch controls page, none of which applies to the 3DS. Switch's English textures are HD redraws of
  language-neutral art or its digital manual. The 3DS manual is Japanese and lives in the base game, which an
  update cannot replace.

## In-game checks (Azahar)

- Both builds boot to the English main menu. The 60 fps build reads "App: 60 FPS"; the 30 fps build with the event
  hooks (the shipped file) reads "App: 30 FPS" on the title screen, in the village and in the Hunters Hub. The checks
  below were played on the 60 fps build.
- Prowler tutorial ("Prowler Training: The Basics"): windows 1 to 3 read "Prowlers Rule, Hunters Drool!",
  "Always Check Your Supply Box!" and "The Map: Don't Leave Without It!", each over its own speech. In klark231's
  build window 1 was "Invalid Message".
- Event quests: see below; listed in English and started without errors.
- No cut-off, overlapping or Japanese text was seen on any screen visited (new game, character creation, Bherna,
  Palico Scout and Board, Hub, Guild Manager and counter dialogue, quest details and loading screens).

## Not done

- Text overflow: every Palico Board help line was checked in game and fits (the longest ends at about 855 of
  1060 pixels), so the measure below is very conservative. It was measured, not seen on every screen. Using the game font's own glyph widths, none of the lines
  this fix-up changed is wider than the widest Japanese line in the same file. In the shipped patch, 151 lines are
  wider than that (134 of them Switch's wording verbatim), mostly one-line menu help: for example "Select a Palico
  whose equipment you'd like to change." is 278 px where the widest Japanese line in that file is 224 px.
  Whether those clip depends on the real width of each help bar.
- Most higher-rank event quests were only seen listed, not played: the HR 4 test hunter started the three converted
  High-rank quests, not the Capcom ones (those are untouched originals, byte-identical to a second source).

## Event quests

On the 3DS, event quests were downloaded into the save, and Capcom's servers are gone. A preservation save
(github.com/FurkanM7/All-Event-Quests-and-Palicoes-MHXX-MHGenU) holds Capcom's 180 Japanese MHXX event quests,
each with Capcom's signature; the patch's update already carries English titles and text for all 180.

How the game handles them (worked out from code.bin and confirmed in Azahar):
- They live in one section of the save (0xB280 to 0x126474): 200 slots of 0x1400 bytes, each a quest archive plus a
  2048-bit RSA signature, with no checksum over the file. Slots 0 to 159 hold event quests, 160 to 199 challenge
  quests. A fresh save has this section empty.
- A quest lists only if its "downloaded" bit is set (bitmaps at +0x4C and +0x54 in that section) and its ID is in
  the game's quest list table `quest\quest_group` (in title.arc, result.arc and village/common.arc). The list
  titles come from `gq.arc`/`gq2.arc`. The signature is checked when the quest is loaded, at 0x4518E0.
- Some quest IDs have several entries in the game's lookup table (1020001 has five, 1110113 two); the preservation
  save has every stored quest flagged under its first entry. (An earlier version of my helper read the table as a
  dictionary, kept only the last entry and wrongly reported those two as unflagged; corrected.)

Switch-only event quests: of 39 Switch event IDs not on the 3DS, 34 are placeholders ("DUMMY", "@",
"Quest Template", stub names). Five are real; four ship: "Felyne Village: Arctic SOS", "Felyne Fishing: Special
Edition", "Felyne Fishing: Extra Edition" and "Springing the Trap" ("XX Trials: Gravios" cannot work, see below). A converter turns Switch quest files into
the 3DS format; it reproduces all 1,330 quests both versions share byte for byte. To run
unsigned quests, the CIAs replace the instruction that marks a failed signature as invalid (`movne r6,#0` at
0x4518E8, file offset 0x3518E8) with a no-op. Their titles were added to gq/gq2.arc, and their IDs to `quest_group`.

Event-quest text checked against the genuine Japanese: the quests in the preservation save carry their own Japanese
questData, so all 180 were compared line by line (1,260 lines; 165 use Switch's official English, 15 were the
porter's own). 23 lines fixed: the three small-monster swaps settled from the Japanese and the spawn data (Gargwa,
Kelbi and Bnahabra, not Larinoth, Aptonoth and Vespoid), Maccao for Great Maccao, Rathalos for "Fire Dragon",
objectives that added or dropped parts (Diablos's horns only; Plesioth's head and top fin), "Nyanter-san" ->
Prowler, a few meaning and typo fixes, and five slips in Capcom's own Switch text ("Robot-crazy Father" for
ロボット工学の父, "Father of Robotics").
"XX Trials: Gravios" is not shipped: Arena challenge quests need a fixed-loadout record (0x800 bytes each after the
quest slots) that exists for all 40 genuine challenge quests and in no data for Gravios on either platform.

Checked in Azahar on an HR 1 hunter: Low > Event lists 12 quests, the 11 low-rank Capcom ones plus "Felyne
Fishing: Special Edition". "Sanrio: Gudetama, Let's Do It" and "Felyne Fishing: Special Edition" were both accepted
and loaded into the field. On a copy of the preservation save (hunter "Palico", HR 4, real progress) with the
184 set: High > Event (11 pages) lists the other three Switch-only quests, and all three were accepted, loaded into
the field and abandoned with no error: "Felyne Village: Arctic SOS" (Hunter mode, Tigrex), "Felyne Fishing: Extra
Edition" and "Springing the Trap" (Prowler mode). Editing the HR number alone does not work (hunter+0x28 is only the
save-select summary; the game still showed HR 1), so a really progressed save was used.

Independent check: SilverJolteon's MHXX/MHGU Save Manager (silverjolteon.github.io/MHGU/save-manager) embeds a
clean 3DS save with the event quests. Its 180 quests are byte-identical to the ones built in here (archives and signatures), from a
different source than the preservation save; only their slot order and some claimed/pending flags differ.


### Event Palicoes and the other downloads

The in-game Download menu (now offline) offered Quests, Palicoes, Item Packs and Extras (guild card titles,
backgrounds and poses, pet costumes, Trader wares, Wycademy points).
- Palicoes: a hunter keeps 84 Palico slots of 0x144 bytes at +0x23BB6 in its save section. The preservation
  save's hunter "Palico" holds 60 event Palicoes there, more than the game shows: the roster holds 36 on a new save
  (more later in the game), and with 62 stored the lists stopped at 36 and the dismiss list read "Spots Left -26".
  So the roster is the wrong place for them.
- The right place: the save header holds a 50-slot list at offset 0x2A (0x144 per entry) that is the Palico
  Scout's "Hire a Special Palico" list; the game itself writes Sunsnug and Caligold there after Claim Extras,
  byte-identical to SilverJolteon's Save Manager's English records. The CIAs fill it once (see "Event content built
  into the CIA") with 50 of the 60. In game: all 50 listed over 9 pages, Araujo hired for 400z and used as Prowler.
  The 33 Japan-only collab Palicoes (Capcom never localised them) carry English names, comments and namegivers,
  each measured with the game font to fit its panel.
- The event storage block also carries the challenge quests (0x800 records after the
  quest slots) and the downloaded Item Packs: 6 packs, claimable at the Housekeeper (Your House > Downloadable
  Content > Claim Items); claimed in game, contents in English. The CIAs leave them out (re-adding them at
  every load would make them claimable again each session); the item-pack installer (3DS app or browser page)
  writes them into the save once. Their names were Japanese (Japan-only packs, no
  official English); they are named "MHGU Honey Set", "Hunter Support Set", "Summit Cheer Set",
  "Summit Memorial Set", "Switch Launch Pack" and "Rookie Boost Set". Guild card collab poses are listed as
  "Collaboration bonus".
- "Claim Extras" (New Game > Claim Extras) is not a download: it gives bonuses for save data of five other games
  (Monster Hunter Stories, the demo, Poka Poka Airou Village DX, Monster Hunter 4 Ultimate, USJ Real Pack). The game
  probes each game's Japanese extra data (IDs 0x16E1 with mhr_sys.sav, 0x1971 "trial", 0x166E, 0x11D7, and 0x1554
  plus a flag in a Monster Hunter Generations save). Without them every one reported "missing or corrupt".
  The CIAs now change two instructions in the title code (0x36B828: "missing" takes the "loaded" path; 0x36B860:
  the USJ bonus no longer also needs a Generations save); the probes themselves and the real save-transfer check
  are untouched. The 37 bonus entries (game table at 0xD74000): Airou Village DX: Palico Sunsnug, Baby Journals,
  4 guild card titles, 1 guild card extra; 4 Ultimate: Palico Caligold, Potion x20, Mega Potion x10, Honey x30,
  Lifepowder x10, Voucher x10, 5000 zenny, 5000 points; Stories: Navirou Ticket x9, Steel Egg x30, Silver Eggs,
  5 titles, 1 extra; demo: Horns Coin x30, Mega Potion x20, Well-done Steak x20, Iron Pickaxe x20, Bug Net x20;
  USJ: Horns Coins, Slickaxe x20, Armor Stone x30, Heavy Armor Sphere x30, King Armor Sphere x20.
  Checked in game: "The following bonuses were loaded:" with all five, the Housekeeper's "Claim Bonuses" handed
  them out, a second Claim Extras says "No bonuses available to receive." The second Silver Egg and Baby Journal
  entries did not show up in the item box; that is the game's own hand-out logic, which the change does not touch.
  The Claim Extras list said "Monster Hunter 4G" while the Housekeeper says "Monster Hunter 4 Ultimate"; the list
  now uses the official English name too.

## klark231's code changes (compared with Capcom's official v4.8.0 update)

With Capcom's untouched update (provided later) the code could be compared directly: 17 places differ.
- 60 fps: the target frame rate 30.0 -> 60.0 (the only change tied to frame rate; the 30 fps build resets it).
- Shoutout (chat shortcut) length 15 -> 30 characters in five places; the keyboard still caps entry at 26 and the
  save field holds it, so nothing overflows. Kept.
- Play-time cap 9999:59:59 -> about 555,555 hours, and a guild card quest counter cap 9,999 -> 29,999. Cosmetic.
- Eight checks in the armour pairing code (0xAE2F0C to 0xAE2FB4) turned off, which lets Blademaster and Gunner
  armour pieces be mixed. It works only because of leftover processor flags (a `mov` where a `cmp` was).
  Restored to Capcom's original in both fix-up builds (the rest above is kept).
- Data files: besides the translation, klark231 added 10 model files for one armour set (695); no layouts,
  motions or data tables were changed. The keyboard module has a one-byte change to a Japanese input option.
- The online Hub text (networkvillage) was Switch's file (382 lines in Switch order) where the 3DS update has 360.
  From line 355 on the game would show the wrong messages (for example "HR (Max)" where the Hunter Search prompt
  belongs). Rebuilt in Capcom's 3DS layout with the English matched by label; two crossplay notices Switch never
  had were translated, and the Switch-side friend notice was turned around for a 3DS player.
- Character Creation menu (New Game): klark231 restyled the menu bars black but left the unselected labels in
  `title04` black, so "Claim Extras" and "Reuse Data" were invisible unless highlighted (Capcom's original shows
  all three on red bars). The fix-up turns the unselected labels white, re-encoding only those blocks; checked in
  game, all three entries now read. This was the only texture defect found; the lobby image that first looked
  opaque has proper transparency (a preview bug on my side).
- Code text scan: no Japanese a player would see in the code or modules (debug labels, the keyboard's banned-word
  list and kana tables). One default string, "かけだしハンター" (Fledgling Hunter), is copied into a text object as
  a fallback; it was not seen in game. New Game > Create New Character opens the name entry with an empty
  field (checked 2026-10-03), so it is not the default hunter name.
- Checked 2026-10-03 on the rebuilt CIAs: the 30 fps build shows 30 FPS on the title screen (the 60 fps build
  52 to 60); the Palico Scout list shows the translated names on pages 5 to 8, with comments and namegivers
  inside their panels.

## Event content built into the CIA (2026-10-03)

Two small code hooks make the event content appear without editing the save. When the game loads the
save's event section and finds no event content at all (the save tool's own rule: no download flags, no
stored quest), it reads `dlc_event_store.bin` from the update's romfs: the 184 quests with their flags,
without the 6 item packs. When it loads the Palico Scout list and finds no event Palico (ids 102 to 159;
Sunsnug and Caligold come from Claim Extras), it adds the standard 50 into the empty spots, once. A
normal save never writes the event section back, so the quests are re-added at every load while these CIAs
are installed; the Scout list is saved like any other. Item packs stay with the optional browser page,
because re-adding them at every load would make them claimable again each session.

The standard 50 are the Save Manager's set with one swap: the first Nyarick (same name and comment as the
second) out, Ranger 2 in. Measured against a community list of the 60 DLC Palicoes and their skills, the 50
hold every skill: the two skilled Palicoes left out (Paselu and that Nyarick) both have Def centric, which
Nekki and Seven X also carry, and the other eight left out are the celebrity collabs, which have no skill.

Tested in Azahar on a never-downloaded save, after a reboot, and on a save that already had event content
(left alone). The hook code was also reviewed separately by stepping it through an ARM interpreter.

## The mods

The author's GBAtemp post (thread 609362) says the patch is built on the official 1.4.0 update, with the default
frame rate set to 60 fps, and offers a cheat to go back to 30. A "Crossplay" variant also exists that talks to
the Switch servers; this file is the No Crossplay one (Japanese servers). The 60 fps change was found: in the engine's
main-system constructor, `vldr s0, [pc, #0x30c]` at 0x1CCCC8 loads a constant from 0x1CCFDC and `vstr s0, [r4, #0x30]`
stores it as the target frame rate, the same field the frame timer reads (`vldr s3, [r6, #0x30]` at 0x88E584).
The patch has 60.0 there; the Japanese v1.0 code has 30.0 with identical bytes around it. That one constant is the
whole difference, which matches the author's 30 fps cheat (it only writes 30.0 into a frame-rate setting).

So the fix-up ships two CIAs. Their code is klark231's except for the documented patches (the event-quest
signature check, Claim Extras, the armour-mixing rule and the two event-content hooks), and the 30 fps one differs
from the 60 fps one only in the frame-rate value (60.0 to 30.0). Checked in Azahar on the shipped files: the 60 fps build reads "App: 60 FPS" and the 30 fps build "App: 30 FPS"
(title screen, village and Hub, 2026-12-16).

## Files

- `official_v4.8.0_to_fixup1_60fps.xdelta` and `..._30fps.xdelta`: turn your own decrypted dump of the official
  update into `MHXX_English_V3.1_fixup1_60fps.cia` or `..._30fps.cia`, complete update CIAs that replace
  klark231's (same title ID 0004000E00197100 and version v4224). Install one; switching is installing the other.
  The two CIAs are also attached to the fix-up 1 release, ready to install.
- `MHXX_Item_Pack_Installer.3dsx` (Homebrew Launcher) and `MHXX_Item_Pack_Installer.html` (browser): optional, write
  the 6 item packs into the save. See INSTALL.txt.
