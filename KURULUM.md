# ESTRAM Az Gören Modu — Telefona Kurulum

Bu klasör telefonda **uygulama gibi** çalışan bir web uygulamasıdır (PWA).
Kurulduğunda ana ekranda kendi ikonuyla durur, internet olmadan da açılır.

Dosyalar:
- `index.html` — uygulamanın tamamı (tek dosya)
- `manifest.webmanifest` — uygulama adı, ikonu, tam ekran ayarı
- `sw.js` — çevrimdışı çalışma için önbellek
- `icon-192.png`, `icon-512.png`, `icon-512-maskable.png` — ana ekran ikonları

## Önemli: telefona nasıl açılır?
Telefonun tarayıcısı "kur" seçeneğini ancak sayfa **https** ile açıldığında gösterir.
Bu bilgisayardaki `127.0.0.1` adresi telefonda açılmaz (sadece bu bilgisayarda çalışır).

En kolay yol:
1. Bu klasördeki `index.html` dosyasını telefonuna gönder (kendine e-posta, WhatsApp,
   ya da dosya paylaşımı).
2. Telefonda dosyayı tarayıcıda aç. Uygulama çalışır.
3. Kalıcı ve **tam ekran uygulama** olması için klasörü bir yere yükle (ücretsiz
   Netlify Drop, GitHub Pages gibi) ve çıkan https adresini telefonda aç:
   - **Android (Chrome):** menüden "Uygulamayı yükle" / "Ana ekrana ekle"
   - **iPhone (Safari):** Paylaş → "Ana Ekrana Ekle"

Yükleme adımı için bana "https adresine yükle" dersen sana adım adım yapıyorum
(hesap açman gerekebilir).

## Uygulamada neler var?
- Seçim ekranı: kocaman aracı (tramvay/otobüs/halk otobüsü) ve hattı seç
- Harita: yalnızca seçilen hattın güzergâhı ve durakları görünür
- SİZ ve ARAÇ göstergeleri çok büyük; istersen gizle/göster
- Sağ üstte **A+** (yazıları büyüt) ve **◐** (yüksek kontrast) düğmeleri
- Sesli anons: seçim ve düğmeler Türkçe sesle okunur (telefon destekliyorsa)
- Alt çubukta sabit büyük düğmeler: GERİ / KONUMUM / ARAÇ
