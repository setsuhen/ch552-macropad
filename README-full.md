# Full reference (optional)

You only need this if you want more detail on bootloader, pinout, or keymap.

---

## Bootloader mode

The CH552 only stays in bootloader for a few seconds. Have the flash script ready and press Enter right after plugging in.

- **Boot button:** Unplug → hold Boot → plug in → release.
- **No Boot button:** Short RST to GND → plug in → release short.
- **WCHISPTool:** You can also use the [official tool](https://www.wch-ic.com/downloads/WCHISPTool_Setup_exe.html) and follow its connect instructions.

---

## Pinout / hardware

The keyboard uses a 5×3 matrix + 3 encoders. Pins are set in `fak-config-keyboard/keyboards/15key3knob/keyboard.ncl`. If keys or knobs don’t match your pad, edit that file, push to GitHub to rebuild, then reflash.

---

## Keymap

- **Layer 0:** Media (vol, mute, play, next/prev), one-key LoL shop macro, keys to toggle Layer 1 and Layer 2.
- **Layer 1:** Same encoders; you can map them in Adobe Audition (or similar) to faders/MIDI.
- **Layer 2:** Number keys and F13–F15; encoders can send mouse up/down. AFK render saver and Pomodoro LED would need extra custom code.

---

## Summary

- **Permanent:** Firmware is on the pad; no PC app at boot.
- **Minimal steps:** Get .ihx from GitHub Actions → put in this folder → run Flash-Macropad.ps1 and follow the prompt.
