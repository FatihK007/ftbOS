# ftbOS açılış animasyonu

Bu klasörde Galaxy Y GT-S5360 için hazırlanmış `bootanimation.zip` bulunur.

- 240x320 çözünürlük.
- ftbOS logosu ve Galaxy Y yazısı.
- Yükleme çubuğu animasyonu.
- CyanogenMod sloganı veya logosu bulunmaz.

`scripts/hazirla.sh` dosyası animasyonu `vendor/ftbos/bootanimation/bootanimation.zip` konumuna kopyalar. Ürün tanımı derleme sırasında bunu `/system/media/bootanimation.zip` konumuna ekler.

Bu işlem Android açılış animasyonunu değiştirir; çekirdek veya bootloader logosunu değiştirmez. Animasyon cihaz üzerinde ayrıca test edilmelidir. Upstream lisans ve telif bildirimleri korunur.
