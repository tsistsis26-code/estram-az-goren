# ESTRAM Az Gören Modu — Telefona Kurulum

Bu klasör telefonda **uygulama gibi** çalışan bir web uygulamasıdır (PWA).
Kurulduğunda ana ekranda kendi ikonuyla durur, internet olmadan da açılır.

## Uygulamanın adresi

**https://tsistsis26-code.github.io/estram-az-goren/**

Bu adres kalıcıdır, giriş gerekmez, hiçbir hesap açman gerekmez.

## Telefona kurulum

1. Adresi telefonunun tarayıcısında aç:
   **https://tsistsis26-code.github.io/estram-az-goren/**
2. **Android (Chrome):** sağ üstteki ⋮ menü → **"Uygulamayı yükle"** (ya da "Ana ekrana ekle")
   **iPhone (Safari):** alttaki Paylaş simgesi → **"Ana Ekrana Ekle"**
3. Ana ekranda **ESTRAM** adıyla, kendi ikonuyla durur. Ona dokunarak açarsın; tarayıcı
   çerçevesi görünmez, tam ekran çalışır.

## Yeni sürüm geldiğinde

Uygulama her açılışta yeni sürümü kendisi almaya çalışır (ağ-öncelikli önbellek).
Yine de eski sürüm görünüyorsa:

1. Sayfayı aşağı çekip **yenile** (ya da adres çubuğundaki yenile düğmesi).
2. Hâlâ eskiyse: tarayıcı ayarları → site verileri/önbellek → bu site için temizle,
   sonra adresi tekrar aç.
3. Ana ekrana kısayol eklediysen: kısayolu silip adresi yeniden aç, tekrar "Ana ekrana ekle".

Hangi sürümün açık olduğunu ekranın altındaki **"Sürüm vNN"** yazısından anlarsın.

## Dosyalar

- `index.html` — uygulamanın tamamı (tek dosya)
- `manifest.webmanifest` — uygulama adı, ikonu, tam ekran ayarı
- `sw.js` — çevrimdışı çalışma için önbellek
- `icon-192.png`, `icon-512.png`, `icon-512-maskable.png` — ana ekran ikonları
- `tarife-kontrol.sh`, `tarife-durum.json`, `.github/workflows/tarife-kontrol.yml` —
  tramvay tarifesinin günlük kontrolü

## Uygulamada neler var?

- **Otobüs:** durak ara → VARİŞLERİ GÖSTER → durağa yaklaşan otobüsler "kaç dakika" olarak,
  10 saniyede bir kendiliğinden yenilenir. TABELAYLA KARŞILAŞTIR düğmesi belediyenin
  tabelasıyla aynı ucu doğrular.
- **Tramvay:** 9 hat, duraklar başlangıç → bitiş sırasıyla; SEFER SAATLERİ ekranında
  ESTRAM'ın resmi hareket saatleri (iki yön, Pazartesi–Cumartesi ve Pazar ayrı).
  Ekran açılınca şu anki saate kayar, o satır yeşil işaretlenir.
- Sağ üstte **A+** (yazıları büyüt) ve **◐** (yüksek kontrast) düğmeleri.
- Sesli anons: seçimler ve düğmeler Türkçe sesle okunur (telefon destekliyorsa).
- Harita yok: yalnızca seçilen hattın durakları alt alta, büyük yazıyla.

## Bilinen sınırlar

- **Tramvayda canlı araç konumu yok.** Belediyenin canlı sisteminde yalnızca otobüs hatları
  var; bu yüzden tramvayda "kaç dakika kaldı" gösterilmiyor, resmi sefer saatleri gösteriliyor.
- **Tarife otomatik güncellenmiyor.** ESTRAM hareket saatlerini resim olarak yayınlıyor;
  uygulama değişikliği fark edip kırmızı uyarı verir, yeni saatlerin işlenmesi gerekir.
- Canlı veri yoksa ekranda açıkça yazılır; uydurma veri gösterilmez.
