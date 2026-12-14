#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
ANDROID_TOP="$(pwd)"

if [ ! -f "$ANDROID_TOP/build/envsetup.sh" ]; then
  echo "HATA: Betigi Android ICS kaynak agacinin kokunde calistirin."
  exit 1
fi
if [ ! -d "$ANDROID_TOP/device/samsung/totoro" ]; then
  echo "HATA: device/samsung/totoro bulunamadi. Once repo sync yapin."
  exit 1
fi

DEVICE="$ANDROID_TOP/device/samsung/totoro"
mkdir -p "$ANDROID_TOP/vendor/ftbos/bootanimation"
cp "$REPO_DIR/device/samsung/totoro/ftbos_totoro.mk" "$DEVICE/ftbos_totoro.mk"
cp "$REPO_DIR/branding/bootanimation.zip" "$ANDROID_TOP/vendor/ftbos/bootanimation/bootanimation.zip"

PRODUCTS="$DEVICE/AndroidProducts.mk"
if ! grep -q 'ftbos_totoro.mk' "$PRODUCTS"; then
  printf '\nPRODUCT_MAKEFILES += \\\n    $(LOCAL_DIR)/ftbos_totoro.mk\n' >> "$PRODUCTS"
fi

VENDORSETUP="$DEVICE/vendorsetup.sh"
if ! grep -q 'ftbos_totoro-eng' "$VENDORSETUP"; then
  printf '\nadd_lunch_combo ftbos_totoro-eng\n' >> "$VENDORSETUP"
fi

echo "ftbOS urun dosyalari ve acilis animasyonu kopyalandi."
