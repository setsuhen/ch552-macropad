# 15-key + 3 rotary encoders (CH552T/CH552G clone, VID_0816 PID_2474)
# Matrix 5x3 = 15 keys; 3 encoders use 6 pins. Adjust cols/rows/encoder pins to match your PCB.
let { ColToRowKey, PhysicalEncoder, .. } = import "fak/keyboard.ncl" in
let { CH552T, .. } = import "fak/mcus.ncl" in

{
  mcu = CH552T,
  usb_dev = {
    vendor_id = 2070,   # 0x0816 = WCH
    product_id = 9332,  # 0x2474
    product_ver = 256,
  },
  matrix = {
    cols = [10, 11, 12, 13, 14],
    rows = [35, 34, 33],
  },
  encoders = [
    PhysicalEncoder 15 16 4,
    PhysicalEncoder 17 30 4,
    PhysicalEncoder 31 32 4,
  ],
  keys =
    let M = ColToRowKey in
    [
      M 0 0, M 1 0, M 2 0, M 3 0, M 4 0,
      M 0 1, M 1 1, M 2 1, M 3 1, M 4 1,
      M 0 2, M 1 2, M 2 2, M 3 2, M 4 2,
    ],
}
