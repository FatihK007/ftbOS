# ftbOS 1.0

**Samsung Galaxy Y GT-S5360 (totoro) için Android 4.0.4 tabanlı özel ROM projesi.**

ftbOS, Galaxy Y üzerinde çalışan eski Android 4.0.4 / ICS platformunu temel alır. Amaç, cihazın donanım desteğini korurken sistemi ftbOS adı, açılış animasyonu ve arayüz düzenlemeleriyle yeniden hazırlamaktır.

> **Durum: Geliştirme aşamasında. Henüz doğrulanmış kurulum paketi değildir.**
>
> Önceki ROM denemesi CWM 5.0.2.8 üzerinde `/system` biçimlendirme aşamasında durmuştur. Bu nedenle hiçbir ZIP şu anda güvenli ve çalışır sürüm olarak sunulmaz.

## Hedef cihaz

| Özellik | Bilgi |
|---|---|
| Telefon | Samsung Galaxy Y |
| Model | GT-S5360 |
| Kod adı | `totoro` |
| Platform | Broadcom BCM21553 |
| Android tabanı | Android 4.0.4 / ICS |
| Hedef mimari | ARMv6 |

**Başka telefonlarda denemeyin.** GT-S5360 ile aynı isimli veya benzer görünen modellerin bölüm yapısı farklı olabilir.

## Proje yapısı

- `local_manifests/roomservice.xml`: ICS kaynak ağacına Galaxy Y cihaz, ortak cihaz, kernel ve üretici depolarını ekler.
- `scripts/derle.sh`: ftbOS derleme hedefini hazırlar ve OTA paketi üretir.
- `branding/`: ftbOS açılış animasyonu ve marka dosyaları için alan.
- `docs/`: kurulum hatası, cihaz uyumluluğu ve test notları.

Android'in tüm kaynak kodu bu depoya kopyalanmaz. Eski Android kaynak ağacı Repo aracıyla upstream depolardan alınır. Böylece lisanslar ve kaynak geçmişi korunur.

## Kaynak kodunu indirme

Linux veya WSL üzerinde:

```bash
sudo apt-get update
sudo apt-get install git curl python2
mkdir -p ~/ftbOS/source/.repo/local_manifests
cd ~/ftbOS/source
repo init -u https://github.com/CyanogenMod-ARMv6/android.git -b ics
cp /path/to/ftbOS/local_manifests/roomservice.xml .repo/local_manifests/roomservice.xml
repo sync -j4
```

Repo aracı kurulu değilse önce Android Repo aracını kurun. Çok eski ICS kaynakları güncel derleyicilerle doğrudan derlenmeyebilir; uygun eski Java ve ARM derleyici ortamı gerekir.

## Derleme

Kaynaklar ve gerekli üretici dosyaları hazırlandıktan sonra:

```bash
cd ~/ftbOS/source
source build/envsetup.sh
lunch ftbos_totoro-eng
make -j1 otapackage
```

Bu komutlar hedeflenen derleme akışıdır. Derleme sonucu oluşan ZIP, telefonda denenmeden önce arşiv, kurulum betiği, çekirdek ve bölüm işlemleri açısından kontrol edilmelidir.

## ftbOS markası

Kullanıcıya görünen açılış animasyonunda CyanogenMod sloganı yerine ftbOS markası kullanılacaktır. Bu değişiklik yalnızca görsel markalamadır. Kaynak kodundaki lisans, telif ve gerekli atıf metinleri silinmez.

Ayrıntı: [Açılış animasyonu](branding/ACILIS.md).

## Kurulum hatası ve güvenlik

Önceki kurulum betiği `/dev/block/stl9` üzerinde EXT4 biçimlendirme komutundan sonra `Aborted` hatası vermiştir. Bunun nedeni kesinleşmeden biçimlendirme satırı körlemesine silinmemeli veya başka ROM'a ait kernel kullanılmamalıdır.

- Android içindeki root yetkisi, CWM'nin ZIP kurma yetkisinden farklıdır.
- CWM 5.0.2.8'in bölüm ve dosya sistemi desteği cihaz üzerinde doğrulanmalıdır.
- CM7 kernel'i, ICS tabanlı ftbOS için uyumlu kabul edilmez.
- Yedek almadan `/system`, `/data` veya `/cache` biçimlendirmeyin.
- ZIP'in açılabilir olması, telefona kurulabildiği anlamına gelmez.

## Test listesi

- [ ] Temiz kaynak eşitlemesi
- [ ] Derleme ortamı ve ARM araç zinciri doğrulaması
- [ ] Kernel ve ramdisk incelemesi
- [ ] Cihaz bölüm tablosu ve recovery fstab karşılaştırması
- [ ] Kurulum betiği denetimi
- [ ] ZIP bütünlük kontrolü
- [ ] GT-S5360 üzerinde kurulum ve ilk açılış
- [ ] Wi-Fi, Bluetooth, ses, kamera, şebeke, USB ve sensör testleri

## Lisans ve teşekkür

ftbOS, Samsung veya CyanogenMod tarafından desteklenen/resmî bir ürün değildir. Android, çekirdek, cihaz ağacı ve üretici bileşenleri kendi lisanslarına tabidir. Her bileşenin lisans ve telif bildirimleri korunmalıdır.

