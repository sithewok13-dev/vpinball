<!-- Release notes for the iPhone build. The release run (vpinball.yml, run by hand with release=<tag>) uses this file as the release text, so: one line per paragraph or list item (the release page shows every line break), absolute links only (relative ones don't work on a release page), and the exact line "### What's in <tag>" for the tag being released, or the run stops before building. -->
**Visual Pinball for iPhone v0.1**: an unofficial build of [Visual Pinball X](https://github.com/vpinball/vpinball), the free, open-source pinball simulator, with changes for playing tables on an iPhone held upright: tables that fill the screen, bigger touch areas, vivid looks and a few helpers.

**No tables are included, apart from the app's own example table.** Visual Pinball plays tables made by its community (from sites such as [VPUniverse](https://vpuniverse.com) and [VPForums](https://www.vpforums.org)). Tables based on real machines also need that machine's ROM, which isn't included and which we can't help you find.

**One app:** `VPinballX_BGFX-ios.ipa`, called *Visual Pinball* on your home screen.

**New here?** *Known limitations*, *Requirements* and *Install* are near the bottom of this page, just above the download.

### What's in ios-v0.1

The first numbered release. Everything below is what this build adds to the official Visual Pinball app; the rest (PinMAME for ROM tables, backglasses, DMDs, controllers, the web server, the in-game menu) is Visual Pinball's own.

- **Tables fill an upright phone screen.** On an iPhone, tables are seen head on, the way a real machine looks from where you stand, and sized to the screen, instead of each table's view made for a wide monitor. A view you pick later in the in-game menu is kept.
- **Five looks for vivid play.** *Look*, on the first page of the in-game menu: Table's Own, Vivid (the iPhone default), Punchy, Vivid Bright, Arcade and Daylight, each a mix of exposure, colour, contrast and lighting, applied live. New colour Saturation and Contrast settings too.
- **Thumb-friendly touch.** Each flipper has its whole half of the lower screen, so a thumb drifting inward can't nudge (and tilt) the table. No more magna-save areas on the upper screen, which many tables use for options of their own and which were easy to hit by accident; the side nudges have that room.
- **One tap on START plays.** It puts in a coin, then presses Start, so it works on machines that need a credit (most) and on free play. The first few times a table starts, the touch areas are shown labelled for 8 seconds.
- **Games start by themselves.** On an iPhone, a table puts in a coin and starts a game 4 seconds after it loads, and tries again a few times if no ball moves. Vibration is off by default.
- **The score display at the top.** For tables with a score display (most ROM tables), it sits at the top of the screen, 80% see-through, above the table when there's room. Touch and hold it for half a second to move it (it snaps to the top, the apron and the screen's middle), pinch to resize it, and use the slider to fade it; at 0% it hides, and a small SCORES tab brings it back.
- **Autoplay.** In the in-game menu: the table plays itself (flips, launches, starts a new game) until you touch the screen. Good for showing a table off.
- **60 or 120 FPS.** On a 120 Hz iPhone or iPad, *Frame Rate* in the in-game menu switches between 60 FPS (cooler, uses less battery; the default) and 120 FPS (smoother). Remembered.
- **Easier importing.** The + menu's *Folder* imports a whole folder from Files (iCloud Drive, a USB drive...). Anything dropped in Files > On My iPhone > Visual Pinball > Import is sorted when the app opens. ROM zips go into the shared ROMs folder, backglasses (`.directb2s`) and scripts (`.vbs`) next to their table, and an archive with several tables imports them all.
- **Fixed scripts on import.** Many tables need a patched script to run outside Windows. On import, the table's script is looked up in the community's [vpx-standalone-scripts](https://github.com/jsm174/vpx-standalone-scripts) collection, and the fixed one is saved next to the table when there is one (this needs the internet).
- **Missing ROM warning.** A table whose ROM isn't installed says which ROM it needs before it starts.
- **Build number.** The foot of Settings shows which build you have ("build 16 · Nov 9").

---

### How to play: every control explained

The screen is split into touch areas. Hold the phone upright:

```
+--------------+--------------+
|     COIN     |     MENU     |
+--------------+--------------+
|              |              |
|    NUDGE     |    NUDGE     |
|    (left)    |   (right)    |
|              |              |
+--------------+--------------+
|   FLIPPER    |   FLIPPER    |
|    (left)    |   (right)    |
+--------+-----+-----+--------+
| START  |left |right| LAUNCH |
+--------+-----+-----+--------+
```

**Flippers:** touch anywhere in the lower left or lower right part of the screen. The strip at the very bottom, between START and LAUNCH, is flipper too.

**LAUNCH** (bottom right): hold to pull the plunger back, let go to shoot the ball.

**START** (bottom left): one tap puts in a coin and starts a game. On most tables, tapping it again before the end of the first ball adds a player, as on a real machine.

**COIN** (top left): puts in a coin. **MENU** (top right): the in-game menu.

**NUDGE:** tap the upper left or upper right part of the screen to nudge the table. Nudge too much and the table tilts, as a real one does.

**Seeing the areas:** they're shown labelled the first few times a table starts. To keep them on screen, choose *Enable Touch Overlay* in the in-game menu.

**The in-game menu** (MENU, top right) is Visual Pinball's own. Its first page has this build's *Look*, *Autoplay* and *Frame Rate*, and *Quit* to go back to your tables.

**The score display:** touch and hold it for half a second (a ring fills around your finger) and the game pauses. Drag it, pinch it, or use the slider to fade it. Tap anywhere else to finish; it's kept for that table.

**Autoplay:** MENU, then *Autoplay*. Touch the screen to take over.

**Keyboards and game controllers** work as in the official app: see the [Visual Pinball mobile guide](https://github.com/sithewok13-dev/vpinball/blob/claude/ios-port-discussion-5jm3ys/docs/Mobile.md#keyboards-and-game-controllers).

**Adding tables:** tap **+** on the table list. *Files* imports one file (`.vpx`, `.vpz`, `.vpxz` or `.zip`), *Folder* a whole folder, and *Built in* has the example table. You can also drop files into Files > On My iPhone > Visual Pinball > Import, or upload them from a computer with the web server (Settings). The mobile guide explains [what a table needs](https://github.com/sithewok13-dev/vpinball/blob/claude/ios-port-discussion-5jm3ys/docs/Mobile.md#adding-your-own-tables).

### Known limitations

**Sorry about the bugs.** This is an unofficial beta, made by one fan on top of the Visual Pinball team's work. Expect bugs, and please report them here (link below), not to the Visual Pinball team.

**Multiplayer:** there's no online or Wi-Fi multiplayer, in this build or in Visual Pinball itself. Taking turns on one phone, as on a real machine, is up to each table; it hasn't been tried in this build.

**Tested:** only a few tables have been tried. The pictures and the example table were checked with the same code running on a computer. On an iPad, the touch changes apply but the phone view and the other iPhone defaults don't; the iPad hasn't been tried with this build.

**Same app ID as the official app:** this build uses the App Store app's ID (`org.vpinball.vpinball-bgfx`), so the two may not install side by side. Not tried.

**Tables:** many tables need their machine's ROM, and some need a fixed script to run at all. Fixing scripts on import needs the internet; without it, the table is imported as it is.

**Example table:** its plunger lane sits at the very right edge of the screen in the upright view.

### Requirements

- An iPhone (or iPad) with **iOS 26.6 or newer**.
- Tables: the app has an example table built in. Other tables come from the Visual Pinball community; ROM tables also need their machine's ROM.
- A way to install apps yourself ("sideloading"): [SideStore](https://sidestore.io) or [AltStore](https://altstore.io) (AltStore Classic), with a free Apple ID, or a signing tool such as Feather or Sideloadly. With a free Apple ID, apps must be refreshed every 7 days, and only 3 sideloaded apps can be installed at once.

### Install

1. **Easiest:** on your iPhone, open [sithewok13-dev.github.io/vpinball](https://sithewok13-dev.github.io/vpinball/) and tap *Add to SideStore* or *Add to AltStore*, then install *Visual Pinball* from there. Updates come the same way.
2. **Or** download `VPinballX_BGFX-ios.ipa` below and sideload it with your tool.
3. Open the app. The table list is empty at first: tap **+**, then *exampleTable.vpz* under *Built in*, then **OK**. Tap the table to play.
4. For your own tables: tap **+** > *Files* or *Folder*, or copy them into Files > On My iPhone > Visual Pinball > Import and open the app again.
5. **Updating:** install the new version with the same tool and Apple ID; your tables and settings stay.
6. **Before deleting the app,** copy the *Visual Pinball* folder from Files (On My iPhone) somewhere safe: it holds your tables and ROMs, and deleting the app deletes it.

Found a bug? Please report it here, not to the upstream Visual Pinball project, and say you're on **ios-v0.1** (the app shows its build number at the foot of Settings): https://github.com/sithewok13-dev/vpinball/issues

---

**Thanks.** Visual Pinball was started by Randy Davis, open-sourced in 2010, and has been carried on since by the Visual Pinball team and many volunteers, among them toxie, Vincent Bousquet (vbousquet), fuzzel, francisdb and DJRobX. Jason Millard (jsm174) built the standalone player and the iPhone, iPad and Android apps this build starts from. Thank you all: this build is a few changes on top of more than twenty years of your work. Everyone who contributed is listed in the app (Settings > Credits) and at https://github.com/vpinball/vpinball/graphs/contributors

Visual Pinball also rests on [PinMAME](https://github.com/vpinball/pinmame) (Steve Ellenoff, Tom Haukap, toxie and the PinMAME team), [libdmdutil](https://github.com/vpinball/libdmdutil) and [libzedmd](https://github.com/PPUC/libzedmd) (mkalkbrenner and others), [libserum](https://github.com/PPUC/libserum) (zesinger and others), [libaltsound](https://github.com/vpinball/libaltsound), [libdof](https://github.com/vpinball/libdof), [bgfx](https://github.com/bkaradzic/bgfx) (Branimir Karadžić), [SDL](https://github.com/libsdl-org/SDL), [Dear ImGui](https://github.com/ocornut/imgui) (Omar Cornut) and Wine's VBScript engine. The example table is by fuzzel, jimmyfingers, jpsalas, toxie and unclewilly. The fixed scripts come from [vpx-standalone-scripts](https://github.com/jsm174/vpx-standalone-scripts), kept by jsm174 and the community. The full list is at https://github.com/sithewok13-dev/vpinball/blob/claude/ios-port-discussion-5jm3ys/third-party/README.md

Licences: Visual Pinball is under the GPLv3+ (some older files still under its earlier MAME-like licence): https://github.com/vpinball/vpinball/blob/master/LICENSE. The libraries have their own licences, listed in the file above.

An unofficial build: not made, endorsed or supported by the Visual Pinball team. Pinball machines, their names and artwork belong to their owners.
