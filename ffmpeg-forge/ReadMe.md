

# FFmpeg Forge

## Overview

FFmpeg Forge is a desktop front end for FFmpeg. You drop files or folders into the window, pick a format, and
click Convert. When you need more, the same window opens into a full toolset: restoration, colour grading, an audio
lab, a node-based pipeline editor, a toolbox of 50 tools, quality control and optional AI engines.

- **Portable.** Nothing to install, nothing written to the registry or to AppData. Copy the folder to a USB stick
  or another PC and run `FFmpegForge.exe`.
- **FFmpeg included.** A full FFmpeg build (`ffmpeg`, `ffprobe`, `ffplay`) is in `bin\`. Every format and filter
  of that build is read at first start and offered in the interface.
- **Originals stay safe.** Files are written next to the source or into a folder you choose. An existing name
  becomes `name (2).mp4`.
- **Optional AI engines.** Nothing is bundled. Each engine is downloaded from its official source by a readable
  install script, only when you ask for it.

## Features

### Conversion and compression

### Restoration Studio

### Color Studio

### Audio Lab

### Audio separation and multichannel remix (Demucs)

### Forge Pipeline Studio

### Forge Toolbox (50 tools)

### Also included

Timeline with frame-accurate In / Out points, side-by-side and curtain preview, scopes, lossless cut / merge /
crop, watch folders, an advanced queue (per-file settings, drag to reorder, pause / resume), DVD and Blu-ray
ripping, AviSynth scripts, subtitle tools, 32K PNG output, image sequences, a filter graph node view, and Ctrl+F
search across every setting and filter.

## Optional AI engines

The AI Model Manager (header button or Tools menu) lists every optional engine with its state and its licence.
**Install** opens the engine's plain-text install script in a console window; **Uninstall** deletes its files after
confirmation.

## Package Parameters

The following package parameters can be set:

- `/NoDesktopIcon` - Don't add an icon to the desktop.

These parameters can be passed to the installer with the use of `-params`.
For example: `choco install ffmpeg-forge -params '"/NoDesktopIcon"'`.

## Maintainer's Note

I produce and maintain Chocolatey packages in my spare time, for free. If you use my packages, and appreciate the time and effort I put into making and maintaining them, please consider [making a small donation](https://www.buymeacoffee.com/jtcmedia). Thank-you!
