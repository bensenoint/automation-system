# T-4 · İlham Panosu — Slack Workflow + Drive Kurulum Rehberi

> Tasarım ekibinin dış referans/inspiration toplama sistemi. Slack'te `ilham {url}` yazınca sistem URL'yi marka bazlı Drive klasörüne kaydeder. Brand Book her marka için ilham linklerini gösterir.

## Neden Bu Sistem?

Şu an tasarımcılar Pinterest/Behance/Dribbble'dan referans bulduğunda:
- Telefonun fotoğraflarına atıyor (kayıp)
- Kendi notlarına yazıyor (paylaşmıyor)
- Slack'e atıyor (ama dağılıyor)

İlham panosu sayesinde:
- Tek komutla kayıt: `ilham {url} {marka}`
- Marka bazlı arşiv (Drive'da)
- Yeni brief açıldığında sistem ilgili markanın son 5 ilhamını otomatik gösterir
- Hangi tasarımcı hangi tarzı seviyor → yetenek matrisine girdi

## ADIM 1 — Slack Workflow Builder

### 1a. Workflow Builder'ı aç
**Desktop:** Slack → workspace adı (sol üst) → **Tools & settings** → **Workflow Builder**
**Web:** https://benseno.slack.com/apps/manage/builder

### 1b. Yeni workflow oluştur
1. Sağ üstte **"+ New Workflow"** veya **"+ Create"**
2. **"Build Workflow"** seç (template'lerden gitme)

### 1c. Trigger seç
**"When a message is posted with keywords"**:

| Alan | Değer |
|---|---|
| Channel | `#benseno-grafik` (veya tüm marka kanalları) |
| Keywords | `ilham` |
| Match type | "Match any keyword" |

### 1d. Adım 1 ekle: Form aç (marka seç)

**+ Add Step** → **"Open a form"**:

Form alanları:
- **Soru 1:** "Bu ilham hangi marka için?"
  - Tip: **Select from a list**
  - Seçenekler: Bauhaus, JNJ Acuvue ME, JNJ Vision TR, Splenda, EgoSport, KuzeyPet, HasVet, VDM PetDent, Tour2America, Gürsoy, Kalemar Serve, Copic, Marshmallow, Panfix, Lamy, Amos, Ferplast, Supreme, SimpleSolution, **Genel (markaya bağlı değil)**
  - Required: ✅
- **Soru 2:** "Kısa not (opsiyonel)"
  - Tip: **Short answer**
  - Required: ❌
  - Placeholder: "Bu referansta beğendiğin yan / hangi proje için"

### 1e. Adım 2: Confirmasyon mesajı

**+ Add Step** → **"Send a message"**:

- **Send to:** "Person who triggered the workflow" (DM)
- **Message:**
```
✅ *İlham eklendi!*

🏷️ *Marka:* {form_response_marka}
🔗 *URL:* {original_message}
📝 *Not:* {form_response_not}

Sistem 30 dk içinde Brief Sync sırasında ilgili Drive klasörüne işler.
İlham panosunda görmek için:
🎨 [İlham Panosu Drive Klasörü](https://drive.google.com/drive/folders/14gzFxG5gnigWLPh3Qc1pNTNS14u3BMMK)
```

### 1f. Adım 3: Etiketle (Brief Sync için)

**+ Add Step** → **"Send a message to a channel"**:

- **Send to channel:** `#benseno-grafik` (veya yeni kanal `#benseno-ilham`)
- **Message:**
```
🎨 *İlham*: {form_response_marka} · {original_message} · _{form_response_not}_ — <@{triggering_user}>
```

Bu mesaj `🎨 *İlham*` ile başlar. Brief Sync bunu yakalar.

### 1g. Yayınla
Sağ üst **"Publish"** → ✅ Workflow yayında.

## ADIM 2 — Drive Klasör Yapısı

Drive'da `Tasarım Dashboard` klasörü altına ek olarak:

```
📁 Tasarım Dashboard/
   📁 inspiration/
      📁 bauhaus/
      📁 jnj-acuvue-me/
      📁 jnj-vision-tr/
      📁 splenda/
      📁 egosport/
      📁 kuzeypet/
      📁 hasvet/
      📁 vdm-petdent/
      📁 tour2america/
      📁 gursoy/
      📁 kmr-serve/
      📁 kmr-copic/
      📁 kmr-marshmallow/
      📁 kmr-panfix/
      📁 kmr-lamy/
      📁 kmr-amos/
      📁 kzy-ferplast/
      📁 kzy-supreme/
      📁 kzy-simplesolution/
      📁 genel/
```

Bu klasörleri elle veya bir Brief Sync run'ında otomatik oluşturabiliriz.

## ADIM 3 — Brief Sync'e Entegrasyon

Brief Sync prompt'una eklenecek (P2-B):

### Yeni Adım 1e — İlham mesajlarını yakala

```
Adım 1e (1d'den sonra eklenecek):

slack_search_public ile son 30 dk'daki #benseno-grafik kanalında "🎨 *İlham*" ile başlayan mesajları ara.

Her ilham mesajı için:
1. Marka, URL, not, kullanıcıyı parse et
2. Drive'da inspiration/{marka}/ klasörüne URL'yi ekle:
   - Dosya formatı: HTML bookmark (.html) veya Google Docs link bookmark
   - Dosya adı: ilham-{tarih}-{kullanıcı}-{kısa-not-kebab}.html
3. Brand Book Canvas'ta o markanın bölümüne "💡 *İlham panosu:* [son 5 link]" satırı ekle/güncelle
```

### Yeni brief açılırken (Şablon 2'ye ekle):
```
🎨 *Son ilhamlar:* [3 son link, marka için] (Drive'dan)
```

## ADIM 4 — Kullanım Örneği

**Tasarımcı:** Pinterest'te beğendiği bir banner görür.

1. URL'yi kopyalar (örn. https://pinterest.com/pin/123456789).
2. `#benseno-grafik` kanalında yazar:
   ```
   ilham https://pinterest.com/pin/123456789
   ```
3. Bot form açar: "Bu hangi marka için?" → Bauhaus seçer.
4. "Not?" → "Tipografi-fotoğraf dengesi güzel" yazar.
5. ✅ Bot DM ile teyit, kanala mesaj atar.
6. Bir sonraki Brief Sync (max 30 dk) → URL `inspiration/bauhaus/` klasörüne işler.
7. Bauhaus için yeni brief geldiğinde tasarımcı bu Pinterest linkini Şablon 2'de görür.

## ADIM 5 — Test

İlk hafta:
1. Aylin/İpek 5 marka için 2-3 ilham link ekler.
2. Brief Sync'in bunları doğru klasöre koyduğunu doğrula.
3. Bauhaus için bir brief açıldığında Şablon 2'nin "🎨 *Son ilhamlar:*" satırını gösterdiğini kontrol et.

## ALTERNATİF — Daha Basit (Workflow Builder olmadan)

Eğer workflow setup karmaşık gelirse, daha basit yol:
- `#benseno-ilham` adında yeni bir kanal aç
- Tasarımcılar oraya direkt URL atar (mesaj başına marka emoji ile)
- Brief Sync bu kanalı izler, mesajları kategorize eder

Format örneği:
```
🏷️ #bauhaus Pinterest banner — https://pinterest.com/...
🏷️ #lamy minimal kalem layout — https://dribbble.com/...
```

Brief Sync `#bauhaus`, `#splenda` gibi marka tag'lerini yakalar.

## HEMEN BAŞLA

1. **Workflow Builder'ı aç** (yukarıdaki adım 1)
2. **Drive'da `inspiration/` klasörünü oluştur** (manuel, tek seferlik 5 dk iş)
3. **Brief Sync prompt'una entegrasyon eklenmesini iste:** Cowork'a "T-4 İlham entegrasyonu Brief Sync'e ekle" yaz, ben otomatik eklerim

İlham toplamak iki dakika alır, ama 6 ay sonra her marka için **50+ referans** birikmiş olur. Yeni tasarımcı eklendiğinde inanılmaz değerli bir kaynak.

---

**Tarih:** 8 Mayıs 2026 · **Versiyon:** T-4 v1
