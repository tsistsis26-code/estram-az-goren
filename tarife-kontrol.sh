#!/usr/bin/env bash
# ESTRAM hareket saatleri sayfasindaki tarife imzasini (tarih + damga) okuyup tarife-durum.json'a yazar.
# estram.com.tr bazen yavas/erisilemez oluyor; bu yuzden 3 kez denenir ve hata is akisini durdurmaz.
set +e
SIG=""
for i in 1 2 3; do
  curl -s -m 60 --retry 1 "https://www.estram.com.tr/hareket-saatleri.php?cat_icerik=4" -o hs.html
  SIG=$(grep -oE "big-[0-9]+-4-[0-9]{4}-[0-9]{2}-[0-9]{2}-[0-9]+\.jpg" hs.html | head -1)
  if [ -n "$SIG" ]; then break; fi
  echo "deneme $i basarisiz, 15 sn sonra tekrar..."
  sleep 15
done
if [ -z "$SIG" ]; then echo "imza bulunamadi - tarife kontrol edilemedi"; exit 0; fi
TARIH=$(echo "$SIG" | sed -E 's/.*-4-([0-9]{4}-[0-9]{2}-[0-9]{2})-.*/\1/')
DAMGA=$(echo "$SIG" | sed -E 's/.*-([0-9]+)\.jpg/\1/')
TODAY=$(date -u +%Y-%m-%d)
ESKI=$(grep -oE '"damga": *"[0-9]+"' tarife-durum.json | grep -oE '[0-9]+' || true)
if [ "$ESKI" != "$DAMGA" ]; then
  echo "TARIFE DEGISTI: $TARIH $DAMGA"
  DEG="true"
else
  echo "tarife ayni: $TARIH $DAMGA"
  DEG="false"
fi
cat > tarife-durum.json <<JSON
{
  "tarih": "$TARIH",
  "damga": "$DAMGA",
  "kontrol": "$TODAY",
  "degisti": $DEG
}
JSON
