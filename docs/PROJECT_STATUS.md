# ftbOS yeniden yapım durumu

## Hedef
Samsung Galaxy Y GT-S5360 (totoro), Broadcom BCM21553, Android 4.0.4 / ICS.

## Depoya eklenenler
- ICS kaynak manifesti.
- ftbOS ürün tanımı.
- Kaynak ağacına dosyaları uygulayan hazırlama betiği.
- Derleme betiği.
- ftbOS açılış animasyonu.
- Türkçe proje belgeleri.

## Bilinen kurulum sorunu
Önceki ZIP, CWM 5.0.2.8 üzerinde `/dev/block/stl9` biçimlendirme adımından sonra `Aborted` hatası verdi. Bu hata Android root eksikliği anlamına gelmez.

## Henüz doğrulanmayanlar
- ICS kaynaklarının güncel ortamda temiz derlenmesi.
- Vendor dosyalarının eksiksiz ve lisans bakımından uygun olması.
- Kernel ve ramdisk uyumluluğu.
- Recovery'nin gerçek bölüm biçimlendirme desteği.
- Yeni ZIP'in telefonda kurulması ve ilk açılışı.
- Donanım testleri.

**Bu depoda henüz doğrulanmış, telefona kurulabilir bir ROM sürümü yoktur.** CM7 kernel paketi ICS için uygun kabul edilmez. Bölüm biçimlendirme komutu tahminle değiştirilmemelidir.
