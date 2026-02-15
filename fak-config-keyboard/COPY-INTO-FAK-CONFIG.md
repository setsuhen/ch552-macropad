# Copy into your fak-config fork

1. Fork https://github.com/semickolon/fak-config
2. Clone your fork, then copy this folder into it:

   - From: `ch552-macropad/fak-config-keyboard/keyboards/15key3knob/`
   - To:   `fak-config/keyboards/15key3knob/`

   So that you have:

   ```
   fak-config/
     keyboards/
       15key3knob/
         keyboard.ncl
         keymaps/
           default.ncl
   ```

3. In the fak-config repo (Codespaces or after `nix develop`):

   ```bash
   fak compile -kb 15key3knob -km default
   ```

4. Flash the generated `.ihx` with wchisp (see main README).
