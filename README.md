# Visual Pinball (VPX) for iPhone: a phone-first build

Play **Visual Pinball X** tables on your iPhone, held upright, with touch controls made for thumbs. This is an unofficial fork of [Visual Pinball](https://github.com/vpinball/vpinball), the free, open-source pinball simulator. The Visual Pinball team also makes the official app, free on the [App Store](https://apps.apple.com/us/app/visual-pinball/id6547859926); this build adds changes for playing on a phone.

<img src="https://raw.githubusercontent.com/sithewok13-dev/vpinball/refs/heads/claude/ios-port-discussion-5jm3ys/docs/ios/screenshots/hero-looks.jpg" width="100%" alt="The example table four times side by side, upright as on an iPhone: Table's Own, Vivid, Arcade and Daylight looks">

**No tables are included, apart from the app's own example table.** Tables come from the Visual Pinball community (for example [VPUniverse](https://vpuniverse.com) and [VPForums](https://www.vpforums.org)). Tables based on real machines also need that machine's ROM, which isn't included.

## Cool features

What this build adds to Visual Pinball:

- **Tables fill an upright phone screen**, seen head on like a real machine, instead of a view made for a wide monitor.
- **Five looks** for bright, vivid play (Vivid, Punchy, Vivid Bright, Arcade, Daylight) or the table's own, switched live from the in-game menu.
- **Thumb-friendly touch:** each flipper gets its whole half of the lower screen, nudges on the sides, and nothing in between that tilts the table by accident.
- **One tap on START** puts in a coin and starts, and on an iPhone games start by themselves.
- **The score display at the top**, see-through; hold it to move, resize or fade it.
- **Autoplay:** the table plays itself until you touch the screen.
- **60 or 120 FPS** on 120 Hz screens.
- **Easier importing:** whole folders, an Import folder in Files, ROMs put where they belong, a warning when a ROM is missing, and fixed scripts fetched from the community's [vpx-standalone-scripts](https://github.com/jsm174/vpx-standalone-scripts).

And everything Visual Pinball itself has: real physics, PinMAME for tables of real machines, backglasses, DMDs and their colourisations, game controllers and keyboards, and the in-game menu.

## Install

You need an iPhone with **iOS 26.6 or newer**. This build isn't on the App Store, so you install it yourself ("sideloading"):

- **SideStore or AltStore (easiest).** On your iPhone, open **[sithewok13-dev.github.io/vpinball](https://sithewok13-dev.github.io/vpinball/)** and tap *Add to SideStore* or *Add to AltStore*, then install *Visual Pinball* from there. Updates come the same way.
- **Feather, Sideloadly or another signing tool.** Download `VPinballX_BGFX-ios.ipa` from the [releases page](https://github.com/sithewok13-dev/vpinball/releases) and sign it with your tool.
- **The source by hand.** In SideStore, AltStore or Feather, go to *Sources*, tap **+**, and paste:

  ```
  https://raw.githubusercontent.com/sithewok13-dev/vpinball/refs/heads/claude/ios-port-discussion-5jm3ys/apps/ios/altsource.json
  ```

Then open the app, tap **+** and pick *exampleTable.vpz* under *Built in* to play right away. The [release notes](https://github.com/sithewok13-dev/vpinball/releases) explain every control and how to add your own tables.

## Sorry about the bugs

This is an unofficial beta, made by one fan on top of the Visual Pinball team's work, and only a few tables have been tried. Expect bugs, and sorry for the ones you meet. There's no online or Wi-Fi multiplayer (Visual Pinball doesn't have it either); taking turns on one phone is up to each table and hasn't been tried here. It uses the same app ID as the official app, so the two may not install side by side.

Found a bug? [Report it here](https://github.com/sithewok13-dev/vpinball/issues), not to the Visual Pinball team.

<p>
<img src="https://raw.githubusercontent.com/sithewok13-dev/vpinball/refs/heads/claude/ios-port-discussion-5jm3ys/docs/ios/screenshots/bumpers.jpg" width="32%" alt="The ball between the pop bumpers, two of them lit">
<img src="https://raw.githubusercontent.com/sithewok13-dev/vpinball/refs/heads/claude/ios-port-discussion-5jm3ys/docs/ios/screenshots/touch-areas.jpg" width="32%" alt="The touch areas shown labelled when a table starts: COIN, MENU, NUDGE, FLIPPER, START and LAUNCH">
<img src="https://raw.githubusercontent.com/sithewok13-dev/vpinball/refs/heads/claude/ios-port-discussion-5jm3ys/docs/ios/screenshots/flipper.jpg" width="32%" alt="The ball between the flippers, the right one up">
<img src="https://raw.githubusercontent.com/sithewok13-dev/vpinball/refs/heads/claude/ios-port-discussion-5jm3ys/docs/ios/screenshots/shot.jpg" width="32%" alt="The ball shooting back up the table after a flip">
<img src="https://raw.githubusercontent.com/sithewok13-dev/vpinball/refs/heads/claude/ios-port-discussion-5jm3ys/docs/ios/screenshots/daylight.jpg" width="32%" alt="The Daylight look, the table lit as in a bright room">
<img src="https://raw.githubusercontent.com/sithewok13-dev/vpinball/refs/heads/claude/ios-port-discussion-5jm3ys/docs/ios/screenshots/arcade.jpg" width="32%" alt="The Arcade look">
</p>

*All pictures are Visual Pinball's own example table, drawn by this build's code running on a computer at an iPhone's screen size, not taken on an iPhone. A small test script, not part of the app, launched the ball and flipped for the pictures.*

## Thanks

Visual Pinball was started by **Randy Davis**, open-sourced in 2010, and has been carried on for years by the Visual Pinball team and many volunteers: **toxie**, **Vincent Bousquet**, **fuzzel**, **francisdb**, **DJRobX** and [many more](https://github.com/vpinball/vpinball/graphs/contributors). **Jason Millard (jsm174)** built the standalone player and the iPhone, iPad and Android apps this build starts from. Thank you: this build is a few changes on top of more than twenty years of your work.

It also rests on [PinMAME](https://github.com/vpinball/pinmame) (the PinMAME team), [libdmdutil](https://github.com/vpinball/libdmdutil), [libzedmd](https://github.com/PPUC/libzedmd) and [libserum](https://github.com/PPUC/libserum) (mkalkbrenner, zesinger and others), [bgfx](https://github.com/bkaradzic/bgfx) (Branimir Karadžić), [SDL](https://github.com/libsdl-org/SDL), [Dear ImGui](https://github.com/ocornut/imgui) (Omar Cornut) and the community's fixed table scripts. The example table is by fuzzel, jimmyfingers, jpsalas, toxie and unclewilly.

Not affiliated with or endorsed by the Visual Pinball team. Pinball machines, their names and artwork belong to their owners.

---

*The rest of this page is upstream Visual Pinball's README, by Randy Davis and the Visual Pinball team, from [vpinball/vpinball](https://github.com/vpinball/vpinball). Where it says "the official repository", it means theirs; for the iPhone build, see above.*

# Visual Pinball

*An open source pinball table editor and simulator.*

This project was started by Randy Davis, open sourced in 2010 and continued by the Visual Pinball development team. This is the official repository.

## Features

- Simulates pinball table physics and renders the table with DirectX, OpenGL or [bgfx](https://bkaradzic.github.io/bgfx/overview.html)
- Simple editor to (re-)create any kind of pinball table
- Live editing of most content within the rendered viewport
- Table logic (and game rules) can be controlled via Visual Basic Script
- Over 1050 real/unique pinball machines from ~100 manufacturers, plus over 550 original creations were rebuilt/designed using the Visual Pinball X editor (over 3000 if one counts all released tables, incl. MODs and different variants), and even more when including its predecessor versions (Visual Pinball 9.X)
- Emulation of real pinball machines via [PinMAME](https://github.com/vpinball/pinmame) is possible via Visual Basic Script (Visual PinMAME), or via the libPinMAME-API/plugin
- Supports configurable camera views (e.g. to allow for correct display in virtual pinball cabinets)
- Support for Tablet/Touch input, Joypads, or specialized pinball controllers
- Support for Stereo3D output
- Support for Head tracking via BAM
- Support for VR/XR HMD rendering (including [PUP](https://www.nailbuster.com/wikipinup), [B2S](https://github.com/vpinball/b2s-backglass) backglass and DMD output support)
- Support for WCG/HDR rendering (for now only via the BGFX (D3D11/12) build)
- Support for Windows (x86), Linux (x86/Arm, incl. RaspberryPi and RK3588), macOS, iOS/iPadOS, Android and Meta Quest (the iOS and Android builds are also available via the respective app stores for free)
- Plugin system to drive/fuel all kinds of displays (DMD, backglass, etc), add custom/dynamically-changed content (PUP, Serum, etc), direct output framework (DOF), sensors, and much more (WIP)

## Download

All releases are available on the [releases page](https://github.com/vpinball/vpinball/releases).

## Documentation

Documentation is currently sparse. Check the [docs](docs) directory for various guides and references.

An [unofficial wiki](https://github.com/dekay/vpinball-wiki) is currently being developed. Community contributions, suggestions, and help are welcome to improve the resource for all users.

## How to build

Build instructions are available in the [make directory README](make/README.md).

## Participate

Read through our [contribution](CONTRIBUTING.md) rules carefully before opening PRs, please.
