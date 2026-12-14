<p align="center">
  <img src="gorseller/afis.png" alt="Ses Yükseltici: Android için ses yükseltici ve ekolayzır" width="100%">
</p>

<p align="center">
  <a href="https://github.com/dragony1905/Sound-booster-/raw/main/dist/SesYukseltici.apk"><img src="https://img.shields.io/badge/Android-APK%20indir-4FE3C1?style=for-the-badge&logo=android&logoColor=white" alt="APK indir"></a>
</p>

<p align="center">
  <a href="https://github.com/dragony1905/Sound-booster-/actions/workflows/sound-booster.yml"><img src="https://github.com/dragony1905/Sound-booster-/actions/workflows/sound-booster.yml/badge.svg?branch=main" alt="Derleme durumu"></a>
  <img src="https://img.shields.io/badge/Android-7.0%2B-3DDC84" alt="Android 7.0+">
  <img src="https://img.shields.io/badge/reklam-yok-22A06B" alt="Reklam yok">
  <img src="https://img.shields.io/badge/internet%20izni-yok-22A06B" alt="İnternet izni yok">
</p>

**Ses Yükseltici**, telefonun medya sesine ek kazanç veren küçük (yaklaşık 25 KB) bir Android uygulamasıdır. Kadranı çevir, ekolayzırla sesi ayarla, uygulamayı kapatsan da arka planda çalışsın.

## ✨ Özellikler

| | |
|---|---|
| 🔊 **Yükseltme kadranı** | %0–2000 (+30 dB'ye kadar), hazır seviye düğmeleri |
| 🎚️ **Ekolayzır** | Cihazın bantları; Düz, Bas, Vokal, Tiz hazır ayarları |
| 🎧 **Efektler** | Bas güçlendirme ve surround |
| 🔔 **Arka planda** | Bildirimden Azalt / Artır / Kapat, hızlı ayarlar kutucuğu |
| 🔁 **İki motor** | Biri telefonunda işe yaramazsa alternatifi dene (Android 9+) |
| 🛡️ **Güvenlik** | %60 ve %200 üstü için ayrı onay |

## 📱 Ekranlar

<p align="center">
  <img src="gorseller/ekranlar.png" alt="Yükseltme kadranı, ekolayzır ve yüksek seviye onayı" width="100%">
</p>

## ⬇️ Kurulum

1. [**SesYukseltici.apk**](https://github.com/dragony1905/Sound-booster-/raw/main/dist/SesYukseltici.apk) dosyasını indir ve telefonda aç.
2. İstenirse tarayıcına ya da dosya yöneticine **"Bilinmeyen uygulamaları yükle"** izni ver.
3. Play Protect uyarırsa **"Yine de yükle"**ye dokun. Mağaza dışından gelen uygulamalarda bu uyarı çıkabilir.
4. Uygulamayı aç, bildirim iznini ver, müziği başlat ve kadranı yavaşça artır.

Hızlı ayarlar kutucuğu için: bildirim panelini indir → düzenle → **Ses Yükseltici**'yi ekle.

## ❓ Sık sorulanlar

**Fark duymuyorum.** "Alternatif yükseltme motoru"nu aç, müziği durdurup yeniden başlat. Bazı telefonlar ve oynatıcılar dışarıdan ses efektine izin vermez.

**%2000, 20 kat daha yüksek ses mi?** Hayır. Uygulamanın kendi ölçeğinde +30 dB kazanca karşılık gelir. Telefonun donanım sınırı aynı kalır; %200'ün üstünde ses giderek sıkışır ve bozulur.

**Arka planda kapanıyor.** Telefon ayarlarından uygulamanın pil kısıtlamasını kaldır.

> [!WARNING]
> Yüksek ses işitmeye kalıcı zarar verebilir, hoparlör veya kulaklığı bozabilir. Düşükten başla.

## 🛠️ Geliştirme

Java ile yazıldı, dış kütüphane kullanmaz. Her kod değişikliğinde GitHub Actions uygulamayı derler, emülatörde kurup açar ve APK'yı `dist/` klasörüne koyar.

```bash
gradle assembleRelease   # JDK 17, Android SDK 35
```

APK'yı doğrulamak için: `sha256sum SesYukseltici.apk` çıktısı [`dist/SesYukseltici.apk.sha256`](dist/SesYukseltici.apk.sha256) ile aynı olmalı.

Depodaki imza anahtarı yalnızca kişisel kurulum içindir; mağaza yayınında gizli bir anahtar kullanılmalıdır.

---

<details>
<summary>🇬🇧 <b>English</b></summary>

A tiny, ad-free Android volume booster and equalizer with no internet permission: 0–2000% on the app's scale (up to +30 dB of gain), bass boost, surround, background operation and a quick settings tile. Android does not guarantee global audio effects, so results vary by phone and player. Loud audio can damage your hearing and speakers.

</details>
