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

**Başka telefonlarda denemeyin.** Benzer model adları aynı bölüm yapısına sahip oldukları anlamına gelmez.

## Depo içeriği

- `local_manifests/roomservice.xml`: ICS kaynak ağacına Galaxy Y cihaz, ortak cihaz, kernel ve üretici depolarını ekler.
- `device/samsung/totoro/ftbos_totoro.mk`: ftbOS ürün tanımı.
- `scripts/hazirla.sh`: ftbOS ürün ve açılış animasyonu dosyalarını Android kaynak ağacına kopyalar.
- `scripts/derle.sh`: ftbOS derlemesini başlatır.
- `branding/bootanimation.zip`: ftbOS açılış animasyonu.
- `docs/`: uyumluluk, kurulum ve test notları.

Android'in tüm kaynak kodu bu depoya kopyalanmaz. Eski Android kaynak ağacı Repo aracıyla upstream depolardan alınır; böylece lisanslar ve kaynak geçmişi korunur.

## Kaynakları hazırlama

Önce bu depoyu bilgisayara indir:

```bash
git clone https://github.com/FatihK007/ftbOS.git ~/ftbOS-proje
mkdir -p ~/ftbOS/source/.repo/local_manifests
cd ~/ftbOS/source
repo init -u https://github.com/CyanogenMod-ARMv6/android.git -b ics
cp ~/ftbOS-proje/local_manifests/roomservice.xml .repo/local_manifests/roomservice.xml
repo sync -j4
```

Repo aracı kurulu değilse önce Android Repo aracını kur. ICS kaynakları çok eskidir; uygun eski Java ve ARM derleyici ortamı gerekir. Güncel derleyiciyle doğrudan derlenmeyebilir.

## ftbOS dosyalarını uygula ve derle

Android kaynak ağacının kök dizinindeyken:

```bash
bash ~/ftbOS-proje/scripts/hazirla.sh
source build/envsetup.sh
lunch ftbos_totoro-eng
make -j1 otapackage
```

Derleme betiği de aynı işlemleri sırayla yapar:

```bash
bash ~/ftbOS-proje/scripts/derle.sh
```

Derleme sonucu oluşan ZIP, `out/target/product/totoro/` altında bulunur. ZIP telefonda denenmeden önce kurulum betiği, bölüm işlemleri, çekirdek ve recovery uyumluluğu denetlenmelidir.

## Açılış animasyonu

Açılış animasyonu ftbOS logosu ve yükleme çubuğunu gösterir; CyanogenMod sloganı içermez. `scripts/hazirla.sh` dosyası animasyonu derleme ağacına kopyalar ve ürün tanımı `/system/media/bootanimation.zip` konumuna ekler.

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

ftbOS, Samsung veya CyanogenMod tarafından desteklenen resmî bir ürün değildir. Android, çekirdek, cihaz ağacı ve üretici bileşenleri kendi lisanslarına tabidir. Her bileşenin lisans ve telif bildirimleri korunmalıdır.
