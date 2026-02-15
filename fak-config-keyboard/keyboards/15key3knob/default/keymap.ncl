# Keymap: Layer 0 = Base/Gaming, Layer 1 = Voice/Media, Layer 2 = Productivity
# 15 keys + 6 encoder actions (cw/ccw x3) = 21 bindings per layer.
let { tap, hold, macro, encoder, .. } = import "fak/keycode.ncl" in
let kc = tap.reg.kc in
let me = tap.custom.media in
let XXXX = tap.none & hold.none in
let TTTT = tap.trans & hold.trans in
let htb = { timeout_ms = 200 } in

# League of Legends: open shop and buy (adjust key sequence to your quick-buy)
let lol_shop_buy = macro.make [
  macro.tap kc.B,           # or your shop key
  macro.wait 100,
  macro.tap kc.N1,         # buy from slot 1; change as needed
  macro.wait 50,
  macro.tap kc.ENT,
  macro.tap kc.ESC,
] in

# Layer 0: Base — media + LoL macro
# Layer 1: Voice/DAW — encoders as volume/scroll (host can map to MIDI CC)
# Layer 2: Productivity — layer toggles and placeholders for AFK/Pomodoro
{
  virtual_keys = [
    encoder.cw 0, encoder.ccw 0,
    encoder.cw 1, encoder.ccw 1,
    encoder.cw 2, encoder.ccw 2,
  ],
  layers = [
    # Layer 0 — Base/Gaming
    [
      me.VOLU,     me.VOLD,     me.MUTE,     me.PLAY,     me.NEXT,
      me.PREV,     lol_shop_buy, kc.M,       kc.N,        hold.reg.layer 1 & tap.layer.TG 1 & hold.reg.behavior htb,
      kc.N1,       kc.N2,       kc.N3,       hold.reg.layer 2 & tap.layer.TG 2 & hold.reg.behavior htb, kc.ENT,
      # Encoders: vol up/down, scroll up/down, media next/prev
      me.VOLU,     me.VOLD,
      tap.custom.mouse.WH_U, tap.custom.mouse.WH_D,
      me.NEXT,     me.PREV,
    ],
    # Layer 1 — Voice / DAW (encoders: map in host to MIDI CC or faders)
    [
      me.VOLU,     me.VOLD,     me.MUTE,     me.PLAY,     me.NEXT,
      me.PREV,     TTTT,       TTTT,        TTTT,        hold.reg.layer 1 & tap.layer.TG 1 & hold.reg.behavior htb,
      TTTT,        TTTT,        TTTT,        TTTT,        TTTT,
      me.VOLU,     me.VOLD,
      tap.custom.mouse.WH_U, tap.custom.mouse.WH_D,
      me.NEXT,     me.PREV,
    ],
    # Layer 2 — Productivity (AFK/Pomodoro: use keys; LED/timer need custom C)
    [
      kc.N1,       kc.N2,       kc.N3,       kc.N4,       kc.N5,
      kc.N6,       kc.N7,       kc.N8,       kc.N9,       hold.reg.layer 2 & tap.layer.TG 2 & hold.reg.behavior htb,
      kc.F13,      kc.F14,      kc.F15,      TTTT,        kc.ENT,
      me.VOLU,     me.VOLD,
      tap.custom.mouse.WH_U, tap.custom.mouse.WH_D,
      tap.custom.mouse.UP,   tap.custom.mouse.DOWN,
    ],
  ],
}
