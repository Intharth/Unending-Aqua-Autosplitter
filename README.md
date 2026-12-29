# Unending Aqua Autosplitter

A LiveSplit autosplitter and load remover for both the full release and demo of Unending Aqua.

**Current version:** v0.4

## Features

- Automatic detection of the full game and demo.
- Separate configurable splits for both versions.
- Automatic timer start when the initial loading screen finishes.
- Automatic level splitting.
- Automatic load removal.
- Automatic timer finish upon entering the final loading screen before the ending cutscene.
- Individually configurable intermediate level splits, enabled by default.
- Checkpoint reload detection without duplicate splits.
- For Demo: Automatic timer finish upon end of Demo text appearing

## Level Splits

Intermediate splits trigger when leaving their respective levels.

Beach - Auto Start<br>
Hotel<br>
Hotel 2<br>
Mall<br>
Neon Water Park<br>
Playground<br>
Arcade<br>
Maze<br>
Hospital - Final split/Auto end

## Demo Splits

Beach - Auto Start<br>
Hotel<br>
Hotel 2 - Final split/Auto end

## Installation

Until official LiveSplit integration is available, the autosplitter can be installed manually.

1. Download `UnendingAqua.asl` from this repository.
2. Open LiveSplit.
3. Right-click LiveSplit and select Edit Layout.
4. Add the Scriptable Auto Splitter component from the Control category.
5. Open its settings and select the downloaded ASL file.
6. Configure your preferred level splits.
7. Set your timing method to Game Time to display load-removed time.

## Compatibility

- Unending Aqua – full PC release & original Demo release.
- Windows version of LiveSplit.

The autosplitter reads the game's locally generated log file. It does not modify game files, save data or transmit information externally.

## Bug Reports

Please report any issues through the Issues tab of this repository, including a description of the unexpected behaviour and the circumstances under which it occurred. 
Alternatively, you can reach me via the speedruns discord community linked on the SRC page.

## Speedrunning Community

[Unending Aqua on Speedrun.com](https://www.speedrun.com/Unending_Aqua)
