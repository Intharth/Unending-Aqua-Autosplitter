# Unending Aqua Autosplitter

A LiveSplit autosplitter and load remover for the full release of Unending Aqua.

**Current version:** v0.3.1

## Features

- Automatic timer start when the initial loading screen finishes.
- Automatic level splitting.
- Automatic load removal.
- Automatic timer finish upon entering the final loading screen before the ending cutscene.
- Individually configurable intermediate level splits, enabled by default.
- Checkpoint reload detection without duplicate splits.

## Level Splits

Beach - Auto Start<br>
Hotel<br>
Hotel 2<br>
Mall<br>
Neon Water Park<br>
Playground<br>
Arcade<br>
Maze<br>
Hospital - Final split/Auto end

Intermediate splits trigger when leaving their respective levels.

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

- Unending Aqua – full PC release.
- Windows version of LiveSplit.
- The demo is currently unsupported.

The autosplitter reads the game's locally generated log file. It does not modify game files, save data or transmit information externally.

## Bug Reports

Please report any issues through the Issues tab of this repository, including a description of the unexpected behaviour and the circumstances under which it occurred.

## Speedrunning Community

[Unending Aqua on Speedrun.com](https://www.speedrun.com/Unending_Aqua)
