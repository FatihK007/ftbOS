# ftbOS rebuild status

Last updated: 2026-12-14

## Confirmed project facts

- Target: Samsung Galaxy Y GT-S5360 (`totoro`).
- Intended Android base: Android 4.0.4 / CyanogenMod 9.
- The developer previously produced an OTA ZIP, but installation stopped immediately after the recovery printed `Formatting /system` and then `Aborted`.
- ClockworkMod Recovery 5.0.2.8 was reported on the device.
- The failing installer used an ext4 format operation against `/dev/block/stl9`.
- The phone's actual current partition filesystem and recovery mount behavior have not yet been independently verified.

## Rebuild checklist

### Source and provenance
- [ ] Pin the exact CM9/AOSP source manifest and revision.
- [ ] Re-import and review the `totoro` device tree.
- [ ] Pin a kernel revision known to boot the ICS userspace on BCM21553.
- [ ] Audit vendor blobs and retain their license/provenance notices.
- [ ] Confirm the ARM cross-compiler version and build environment.

### Device and recovery
- [ ] Verify the GT-S5360 partition map from a trusted device-specific source.
- [ ] Compare the recovery fstab with the actual recovery mount table.
- [ ] Verify whether `/system` is RFS or ext4 before choosing any format command.
- [ ] Check the recovery's supported updater-script format and filesystem commands.
- [ ] Never assume a CM7 kernel package is compatible with this CM9 build.

### Branding
- [ ] Replace the user-facing boot animation with ftbOS artwork.
- [ ] Search boot resources and properties for user-visible CyanogenMod boot text.
- [ ] Keep required upstream copyright, license, and attribution notices.
- [ ] Verify the animation archive structure and dimensions.

### Build and release validation
- [ ] Complete a clean build from the pinned source.
- [ ] Inspect the generated boot image and ramdisk.
- [ ] Inspect the final updater-script and every partition operation.
- [ ] Run ZIP integrity checks.
- [ ] Test installation and first boot on a spare/test GT-S5360.
- [ ] Test Wi-Fi, Bluetooth, audio, camera, radio, sensors, USB, and charging.
- [ ] Publish checksums and a clear installation guide only after successful tests.

## Current blocker

The previous installer aborted at the `/system` format step. This is not evidence that Android root is missing. Root access inside the installed Android system is separate from custom recovery's ability to install a ROM.

Do not work around this by blindly deleting the format command or flashing an unrelated kernel. First establish the exact partition filesystem and the recovery's mount/format support.

## Release status

**No verified flashable release is available yet.** This repository currently documents the rebuild plan; it is not a complete Android source checkout.
