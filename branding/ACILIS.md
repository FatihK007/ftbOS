# ftbOS açılış animasyonu

Bu klasör, Galaxy Y GT-S5360 için ftbOS açılış animasyonu dosyalarını barındırır.

## İstenen görünüm

- Ekranda yalnızca **ftbOS** markası.
- CyanogenMod açılış sloganı veya logosu görünmez.
- 240x320 ekran boyutuna uygun kareler.
- Düşük bellek ve eski donanım için hafif animasyon.
- Android'in `bootanimation.zip` biçimiyle uyumlu paket.

## Android biçimi

`bootanimation.zip` içinde `desc.txt` ve sıralı PNG kareleri içeren `part0/` klasörü bulunur. Örnek tanım:

```text
240 320 15
p 0 0 part0
```

Bu tanım 240x320 çözünürlükte, saniyede 15 kare hedefler. Gerçek kareler eklenip cihaz üzerinde test edilmeden tamamlanmış animasyon sayılmaz.

**Not:** Animasyon değişikliği, çekirdek veya bootloader açılış logosunu değiştirmez. Upstream lisans ve atıfları da kaldırmaz.
