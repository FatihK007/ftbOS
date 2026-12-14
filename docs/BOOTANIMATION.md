# ftbOS boot animation

## Branding target

The visible startup animation should say **ftbOS** and should not display the CyanogenMod boot-animation slogan.

This is a user-interface branding change only. It does not remove upstream code, copyright notices, license text, or required acknowledgements from the source tree.

## Android boot animation format

The standard Android boot animation is commonly packaged as:

- `bootanimation.zip`
- `desc.txt`
- One or more frame directories such as `part0/` containing sequential PNG frames

The exact animation resolution, frame rate, and placement must be chosen for the Galaxy Y's display and verified against the device's framework build.

## Integration

1. Create or obtain the ftbOS animation archive.
2. Validate that `desc.txt` matches the frame dimensions and frame directories.
3. Inspect the archive listing and test that all PNG frames decode.
4. Place the verified archive at the device tree's intended boot-animation destination (commonly `system/media/bootanimation.zip`).
5. Rebuild the ROM and inspect the resulting ZIP to ensure the ftbOS animation is included.
6. Test on the GT-S5360. Keep a recovery-accessible backup before testing.

Do not replace the kernel's boot logo or bootloader splash as part of this task unless those components are separately understood and safely recoverable.
