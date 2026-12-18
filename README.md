# Peripheral Battery — an Omarchy bar widget

Shows the battery level of connected Bluetooth mice and keyboards in the
[Omarchy](https://omarchy.org) bar:

![Mouse at 71% and keyboard at 95% in the Omarchy bar](preview.png)

- Reads levels from UPower, so it works with Apple Magic Mouse / Magic Keyboard
  (whose charge comes from the kernel HID driver, not BlueZ) and any other
  mouse or keyboard that UPower can see.
- Turns the urgent color when a device is at 15% or below.
- Hover for device names; click to open the Bluetooth panel.
- Hides itself when no such device is connected.

## Requirements

Omarchy with the Quickshell-based shell, and `upower` (installed by default on
Omarchy). No other dependencies; the widget makes no network requests and
runs no commands except opening the Bluetooth panel on click.

## Install

```bash
omarchy plugin add https://github.com/raghuugare/omarchy-peripheral-battery.git --enable
```

Update with `omarchy plugin update raghuugare.peripheral-battery`, remove with
`omarchy plugin remove raghuugare.peripheral-battery`.

Check what UPower reports with `upower -d`.

## License

MIT
