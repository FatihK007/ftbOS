#!/bin/bash
set -e

# ftbOS 1.0 - Galaxy Y GT-S5360 derleme betigi
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ANDROID_TOP="$(pwd)"

if [ ! -f "$ANDROID_TOP/build/envsetup.sh" ]; then
  echo "HATA: Android ICS kaynak agacinin kok dizininde calistirin."
  exit 1
fi

"$ROOT/scripts/hazirla.sh"
source build/envsetup.sh
lunch ftbos_totoro-eng
make -j1 otapackage

echo "Derleme komutu tamamlandi. ZIP dosyasini out/target/product/totoro/ altinda arayin."
echo "Telefona yuklemeden once updater-script, boot.img ve bolum islemlerini inceleyin."
