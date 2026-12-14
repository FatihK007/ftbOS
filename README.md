# ftbOS 1.0

**Unofficial Android 4.0.4 (Ice Cream Sandwich) ROM project for Samsung Galaxy Y GT-S5360 (codename: `totoro`).**

ftbOS is a community/personal ROM project built around the legacy CyanogenMod 9 device platform for the Galaxy Y. The goal is to provide an ftbOS-branded experience while preserving the device-specific components required for the hardware to work.

> **Development status: experimental / not ready for installation.**
>
> The repository is being reorganized. No ZIP in this repository should be considered a verified, flashable release until it has passed build, archive-integrity, recovery-install, and first-boot tests on a GT-S5360.

## Project goals

- ftbOS-branded boot animation and startup presentation.
- Remove CyanogenMod branding from the user-facing boot animation only.
- Keep required upstream notices, licenses, and attribution for redistributed code.
- Rework the installer for the Galaxy Y partition layout and compatible recovery.
- Preserve device-specific kernel, radio, audio, graphics, camera, Wi-Fi, Bluetooth, and sensor support.
- Document reproducible build and validation steps.

## Target device

| Item | Value |
|---|---|
| Device | Samsung Galaxy Y |
| Model | GT-S5360 |
| Device codename | `totoro` |
| Platform | Broadcom BCM21553 |
| Android base | Android 4.0.4 / CyanogenMod 9 |
| Recovery tested during development | ClockworkMod 5.0.2.8 (reported) |

**Do not flash this project on another model.** Device identity and partition layout must be checked before installation.

## Repository layout

The source tree is being rebuilt in stages. Expected project areas:

- `device/samsung/totoro/` — device configuration, recovery fstab, product makefiles.
- `kernel/samsung/bcm21553-common/` — compatible kernel source and configuration.
- `vendor/samsung/` — required proprietary device components, where legally redistributable.
- `branding/` — ftbOS boot animation and visual assets.
- `docs/` — build, installation, testing, and recovery notes.

Large upstream Android source trees and proprietary blobs are not copied into this repository automatically. They must be obtained from their respective upstream sources and licenses.

## Build overview

A complete Android 4.0.4 build environment and the matching legacy toolchain are required. The intended target is:

```sh
source build/envsetup.sh
lunch ftbos_totoro-eng
make -j1 otapackage
```

These commands are a target build workflow, **not a claim that the current repository is already a complete standalone Android source checkout**. The matching manifest, device tree, kernel, vendor files, and toolchain must be present first.

## Branding

The boot animation will display ftbOS branding instead of the CyanogenMod boot-animation slogan. Upstream license files, copyright notices, and required source attributions must remain intact. Branding changes do not remove the project's technical ancestry.

See [Boot animation notes](docs/BOOTANIMATION.md).

## Safety and release policy

- Back up personal data before any ROM installation.
- Never use a kernel or formatter merely because it was used by another Galaxy Y ROM. Verify compatibility with this exact Android base and partition layout.
- Do not publish an installable ZIP until its updater-script, partition operations, boot image, and recovery compatibility have been reviewed.
- A successful ZIP integrity check alone does not prove that a ROM can be installed or boot.

## Credits and licensing

ftbOS is an independent project and is not affiliated with Samsung or the former CyanogenMod project. Device-tree, kernel, Android framework, and other upstream components remain subject to their original licenses and copyright notices. Preserve all applicable notices when using or redistributing those components.

## Current status

See [PROJECT_STATUS.md](docs/PROJECT_STATUS.md) for the current rebuild checklist and known blockers.
