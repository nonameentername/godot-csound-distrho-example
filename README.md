# godot-csound-distrho-example

![godot-csound-distrho-example](./images/godot_csound_distrho_example.png)

[![builds](https://github.com/nonameentername/godot-csound-distrho-example/actions/workflows/builds.yml/badge.svg)](https://github.com/nonameentername/godot-csound-distrho-example/actions/workflows/builds.yml)

A minimal Godot project using [godot-csound-distrho](https://github.com/nonameentername/godot-csound-distrho) to build a self-contained LV2 and VST3 Csound synthesizer audio plugin with a Godot Web UI.

Currently works with **Godot 4.8 stable**.

## Download

Pre-built LV2 and VST3 plugins for Linux, Windows, and macOS are available on the [Releases](https://github.com/nonameentername/godot-csound-distrho-example/releases/latest) page.

## Setup

### 1. Install the addon

Run the following command from the project directory:

```bash
godot --headless -s package.gd install
```

### 2. Import the Godot resources

```bash
godot --headless --import
```

### 3. Open in Godot

```bash
godot --editor project.godot
```

Make sure Godot's **Web export templates** are installed (**Editor → Manage Export Templates**).

## Export the Plugin

You can export directly from **Project → Export → Export Project…** using any of the included presets (`Linux LV2`, `Linux VST3`, `Windows LV2`, `Windows VST3`, `macOS LV2`, `macOS VST3`), or from the command line:

### Linux LV2

```bash
mkdir -p build/export/linux/godot-csound-distrho-example.lv2
godot --headless --export-release "Linux LV2" build/export/linux/godot-csound-distrho-example.lv2/index.html
```

### Linux VST3

```bash
mkdir -p build/export/linux/godot-csound-distrho-example.vst3
godot --headless --export-release "Linux VST3" build/export/linux/godot-csound-distrho-example.vst3/index.html
```

## Install the Plugin

Copy the exported Linux LV2 bundle to your local LV2 directory:

```bash
mkdir -p ~/.lv2
cp -r build/export/linux/godot-csound-distrho-example.lv2 ~/.lv2/
```

Copy the exported Linux VST3 bundle to your local VST3 directory:

```bash
mkdir -p ~/.vst3
cp -r build/export/linux/godot-csound-distrho-example.vst3 ~/.vst3/
```
