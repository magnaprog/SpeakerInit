# SpeakerInit

A small OpenCore driver for the ASUS ZenBook Pro Duo 15 OLED UX582LR. It switches the speakers on before macOS starts.

Windows can leave the speakers of the Realtek ALC294 switched off, and they then stay silent in macOS and during the start sound. SpeakerInit waits for OpenCore's `AudioDxe` and sets three values of the sound chip: `0x0F`, `0x45`, and `0x1B`. They last until the laptop is powered off. The driver checks the chip's ID first and leaves any other one alone.

## Install

The driver is part of the [UX582 EFI](https://github.com/magnaprog/ASUS-ZenBook-Pro-Duo-15-OLED-UX582-Hackintosh). To use it in another EFI for this laptop, put `SpeakerInit.efi` into `EFI/OC/Drivers` and add it to `UEFI > Drivers` in `config.plist`, after `AudioDxe.efi`.

## Build

`clang` and `lld-link` from [LLVM](https://llvm.org) are needed. Apple's command line tools have no `lld-link`.

```sh
bash build.sh
```

## License and disclaimer

Copyright (c) 2026 Kevin Lee.

[GNU GPL v3](LICENSE), without any warranty. You use it at your own risk. This is an independent project, which ASUS and Apple did not make or approve.
