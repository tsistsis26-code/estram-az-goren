# ESTRAM Az Gören Modu

Eskişehir şehir içi ulaşım uygulaması **ESTRAM**'ın az gören (görme oranı ~%10) yolcular için
hazırlanmış erişilebilir arayüzü. Telefonda uygulama gibi çalışan bir web uygulamasıdır (PWA).

**Yayın adresi:** https://tsistsis26-code.github.io/estram-az-goren/

---

## Neden?

ESTRAM'ın Play Store uygulamasında az görenler düşünülmemiş: simgeler küçük ve anlaşılmıyor,
harita tüm şehri gösteriyor. Bu arayüz bunun için yapıldı:

- **Siyah zemin, sarı (#ffd400) ve camgöbeği (#00e0ff)** — yüksek kontrast
- **Kocaman yazı ve düğmeler** (Verdana taban, 20–23 px)
- **Harita yok** — yalnızca seçilen hattın durakları alt alta, büyük yazıyla
- **Sesli anons** — seçimler ve düğmeler Türkçe sesle okunur (tr-TR)
- **A+** düğmesi yazıları büyütür, **◐** düğmesi yüksek kontrastı açar

## Neler var?

### Otobüs
- 2491 durak, 303 hat (belediyenin akıllı durak verisiyle aynı kaynak)
- Durak ara → **VARİŞLERİ GÖSTER** → durağa yaklaşan otobüsler "kaç dakika" olarak
- **10 saniyede bir** kendiliğinden yenilenir; ekranda son güncelleme saati yazar
- **TABELAYLA KARŞILAŞTIR** düğmesi: belediyenin durak tabelasının kullandığı aynı uca
  çağrı yapıp doğrulanan hat sayısını gösterir

### Tramvay
- 9 hat: 1, 3, 4, 7, 8, 9, 10, 12, 36 — duraklar başlangıç → bitiş sırasıyla
- **SEFER SAATLERİ** ekranı: ESTRAM'ın resmi hareket saatleri tabloları
  (iki yön, "Pazartesi – Cumartesi" ve "Pazar" ayrı)
- Saatler tam saat:dakika olarak yazılır (ör. `05:35 05:39 05:45 05:55`)
- Ekran açılınca **şu anki saate** kayar ve o satırı yeşil işaretler;
  **ŞİMDİKİ SAATE GİT** düğmesiyle geri dönülür
- Tarifenin yürürlük tarihi ve son kontrol tarihi ekranda yazar

## Sınırlar (dürüstçe)

- **Tramvayda canlı araç konumu yok.** Belediyenin canlı sisteminde yalnızca otobüs hatları
  var (303 hattın hepsi otobüs); ESTRAM'ın kendi servisi dışarıya kapalı. Bu yüzden tramvayda
  "kaç dakika kaldı" gösterilmiyor, resmi sefer saatleri gösteriliyor.
- **Tarife otomatik güncellenmiyor.** ESTRAM hareket saatlerini resim (jpg) olarak yayınlıyor;
  uygulama değişikliği fark edip kırmızı uyarı verir, yeni saatleri elle işlemek gerekir.
- **Canlı veri yoksa uydurma yok.** İnternet yoksa/veri gelmezse ekranda açıkça yazılır.
- Play Store'daki ESTRAM uygulaması değiştirilemez (telif ve teknik sınır).

## Veri kaynakları

| Ne | Kaynak |
|---|---|
| Otobüs canlı varış | `https://nimbus.wialon.com/api/locator/4d5af2578d1f42adabc3165aa4456953/` (Eskişehir Belediyesi akıllı durak) |
| Durak/hata yönlendirme | `https://qrdurak.eskisehir.bel.tr/durak/<id>` |
| Tramvay sefer saatleri | `https://www.estram.com.tr/hareket-saatleri.php?cat_icerik=4` |
| Tarife kontrolü | GitHub Actions → `tarife-durum.json` |

## Dosyalar

| Dosya | Ne işe yarar |
|---|---|
| `index.html` | Uygulamanın tamamı (tek dosya) |
| `manifest.webmanifest` | Uygulama adı, ikonu, tam ekran ayarı |
| `sw.js` | Çevrimdışı önbellek (ağ-öncelikli; her sürümde CACHE adı artar) |
| `icon-192.png`, `icon-512.png`, `icon-512-maskable.png` | Ana ekran ikonları |
| `tarife-kontrol.sh` | ESTRAM tarifesinin imzasını okuyup `tarife-durum.json`'a yazar |
| `tarife-durum.json` | Son kontrol tarihi ve tarife damgası |
| `.github/workflows/tarife-kontrol.yml` | Her gün 08:00 (TSİ) tarife kontrolü |
| `KURULUM.md` | Telefona kurulum adımları |

## Telefona kurulum

1. Adresi telefonda aç: https://tsistsis26-code.github.io/estram-az-goren/
2. **Android (Chrome):** ⋮ menü → "Uygulamayı yükle"
   **iPhone (Safari):** Paylaş → "Ana Ekrana Ekle"
3. Ana ekrandaki ikonla açılır, internet olmadan da çalışır.

## Güncelleme nasıl yapılır?

Her yeni sürümde `index.html` içindeki `data-build` damgası ve `sw.js` içindeki `CACHE` adı
artırılır (ör. v20 → v21). Service worker ağ-öncelikli olduğu için sayfa yenilendiğinde yeni
sürüm gelir. Ekranın altındaki "Sürüm vNN" yazısı hangi sürümün açık olduğunu gösterir.

## Katkı / geri bildirim

Bu proje kişisel bir erişilebilirlik çalışmasıdır. Hata veya öneri için depo üzerinden
issue açabilirsiniz.
