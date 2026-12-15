# Generic PS4-style controller — wireless pairing on PS3

**Status:** working (verified 2026-12-14)
**Console:** PS3 Slim — Rebug 4.92 CEX Cobra 8.5, webMAN MOD 1.47.48 (NTFS)

## Controller

| | |
|---|---|
| Model | Unbranded "Game Controller" (two identical units) |
| Retail packaging | "Double-Motor Vibration 4 Wireless Controller" |
| USB identity | `054c:09cc` (Sony DS4 v2 / CUH-ZCT2) |
| Bluetooth name | `Wireless Controller` |
| Bluetooth class | `0x002508` (gamepad) |
| Also pairs to | Linux PC as a standard HID gamepad (`Modalias usb:v054Cp09CCd0100`) |

Not a Sony pad — a generic clone that presents the DualShock 4 v2 identity.

## Pairing method (the one that works)

1. Power on the PS3.
2. Plug the controller into a PS3 USB port with a **data-capable** cable.
3. Press **PS (Home) once** — do **not** hold PS+Share.
4. LED goes steady. Wait ~5–10 s so the USB session exchanges the Bluetooth pairing data.
5. Unplug the cable. The pad stays connected over Bluetooth.

This is the manufacturer flow documented for this class of pad (see Pyle PGMC1PS4
manual §3 "PS4/PS3 Console Connection Method": connect to USB, press the P4/PS key,
LED steady = connected to the console). The pad uses the USB session to obtain the
host's Bluetooth pairing data, then connects on its own.

Do it with the pad near the console and not connected to any other host.

## What does NOT work

PS3 XMB flow: **Settings → Accessory Settings → Manage Bluetooth Devices →
Register New Device → scan → select "Wireless Controller"**.

It fails with: *"An error occurred during the register operation. Try again."*
That message maps to PS3 Bluetooth error `0x80110104` (device disconnected during
registration) or `0x80110106` (device has no pass key). The pad never completes the
XMB registration handshake.

Also tried and ineffective:
- USB resync trick during the scan (unplug → PS+Share → plug back in before selecting).
- Pad reset (pinhole), deleting the PS3's saved Bluetooth devices.
- PC interference ruled out — laptop Bluetooth was off for all attempts.

Note: the PS3 *does* see the pad in the scan list (advertising as `Wireless Controller`);
the scan itself is not the problem.

## Re-pairing / moving to another host

- The pad keeps the pairing across power cycles; if it stops reconnecting, repeat the
  USB + PS flow.
- Pinhole reset: paperclip in the hole on the back (near L2/R2), ~5 s until the bar goes
  dark — clears the pad's stored hosts.
- To use the pad on the PC again: pair it in the PC's Bluetooth settings. Note that while
  the pad is pairing-mode advertising it is visible to every nearby host; keep other
  hosts' Bluetooth off while pairing to the PS3.

## Expected PS3-side limitations (generic DS4 support)

PS3 firmware ≥ 4.60 supports DS4-class pads as generic controllers only:
- PS button does not open the XMB (keep a DS3 or the USB cable handy).
- No rumble, no Sixaxis motion, touchpad/headphone jack unsupported.
- Per-game compatibility varies.

## References

- Pyle PGMC1PS4 manual, §3 "PS4/PS3 Console Connection Method" — USB + P4 key, LED steady, then unplug.
- PS3 error table (bluetooth `0x80110104`, `0x80110106`): https://www.psdevwiki.com/ps3/Error_Codes
- DS4 wireless support added in PS3 firmware 4.60 (July 2014).
