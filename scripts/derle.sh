#!/bin/bash
set -e

# ftbOS 1.0 - Galaxy Y GT-S5360 derleme yardimcisi
# Bu betik Android ICS kaynak agacinin kok dizininde calistirilir.

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [ ! -f build/envsetup.sh ]; then
    echo "HATA: Android kaynak agaci bulunamadi."
    echo "Bu betigi ICS kaynak agacinin kok dizinine scripts/derle.sh olarak koyun."
    exit 1
fi

if [ ! -d device/samsung/totoro ]; then
    echo "HATA: Galaxy Y cihaz agaci eksik."
    echo "local_manifests/roomservice.xml dosyasini .repo/local_manifests/ altina koyup repo sync yapin."
    exit 1
fi

echo "ftbOS icin derleme ortami hazirlaniyor..."
source build/envsetup.sh

# Cihaz agacindaki urun adi upstream ile uyumlu tutulur.
lunch full_totoro-eng
make -j1 otapackage

echo "Derleme tamamlandiysa ZIP dosyasi out/target/product/totoro/ altindadir."
echo "Bu ZIP telefona yuklenmeden once kurulum betigi ve bolum islemleri denetlenmelidir."
