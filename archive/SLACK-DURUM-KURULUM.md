# M10: Slack `/durum` Komutu — Güncel Kurulum Rehberi (2025 Slack)

> ⚠️ **2024 sonu / 2025 güncellemesinde Slack, Workflow Builder'dan "From slash command" trigger'ını kaldırdı.** Slash command artık yalnızca Slack App geliştirme yoluyla yapılabilir.

İyi haber: **Aynı kullanıcı deneyimini "Keyword trigger" ile sağlayabiliriz** — hem daha basit, hem tüm Slack planlarında çalışır, hem daha esnek.

---

## ✅ Mevcut Kurulum (2 Mayıs 2026)

> 🟢 **Sistem aktif olarak `durumm` keyword'ü ile çalışıyor.**
> Slack'te `#benseno-grafik` kanalına `durumm` (çift m ile) yaz → bot DM gönderir.
> Çift m bilinçli seçim: günlük sohbetlerde `durum` kelimesi geçtiğinde yanlış tetikleme olmaz.

## ✅ Önerilen Yöntem: Keyword Trigger

Kullanıcı `#benseno-grafik` kanalına `durum` yazar → bot DM ile bilgileri gönderir. Slash komutla aynı UX.

### Adım 1 — Workflow Builder'ı aç

**Desktop:** Slack → workspace adı (sol üst) → **Tools & settings** → **Workflow Builder**
**Web:** https://benseno.slack.com/apps/manage/builder

### Adım 2 — Yeni workflow oluştur

1. Sağ üstte **"+ New Workflow"** veya **"+ Create"**
2. **"Build Workflow"** seç (template'lerden gitme)

### Adım 3 — Trigger seç

Triggers listesinde **"When a message is posted with keywords"** seç (+ butonu):

| Alan | Değer |
|---|---|
| Channel | `#benseno-grafik` (veya istersen `#general` veya tüm kanallar) |
| Keywords | `durum` (veya çoklu: `durum, pano, brief`) |
| Match type | "Match any keyword" |

> 💡 Birden fazla keyword istersen virgülle ayır. Hepsinde aynı bot mesajı çıkar.

### Adım 4 — Step ekle: DM gönder

**+ Add Step** → **"Send a message"**:

- **Send this message to:** "Person who triggered the workflow" (DM gönderir)
- **Message** alanına aşağıdakini yapıştır:

```
📊 *Benseno Tasarım Durumu*

🎨 *Slack Canvas (ana pano):*
<https://benseno.slack.com/docs/T4Y3R6RAN/F0B1B6XUD44|Tasarım Pano Canvas'ı aç>

📂 *Canlı Dashboard'lar (her 30 dk güncel):*
<https://drive.google.com/drive/folders/14gzFxG5gnigWLPh3Qc1pNTNS14u3BMMK|Tasarım Dashboard klasörü>

📢 *Kanal:* <#C02SZRJGY0M|benseno-grafik>

💡 *Brief format:*
```📋 [İş Açıklaması]
Öncelik: 🔴/🟠/🟡/🟢
Deadline: [tarih]
Saat: [HH:MM]
Atanan: @[tasarımcı]```

🎮 *Reaction'lar:*
🎨 başla · 👀 revize · ✅ bitir · ♻️ yeniden aç
⭐ + 1️⃣..5️⃣ → müşteri memnuniyeti
```

### Adım 5 — Yayınla

Sağ üst **"Publish"** → ✅ Workflow yayında.

### Test

`#benseno-grafik` kanalına yaz:
```
durum
```
Bot anında DM ile yukarıdaki mesajı gönderir.

---

## 🔀 Alternatif Yöntemler

### B. "From a link in Slack"

Kullanıcı bir linke tıklayınca tetiklenir.

1. Trigger: **"From a link in Slack"**
2. Workflow ismi: `Tasarım Durumu`
3. **Save** → Slack bir link verir
4. Linki **#benseno-grafik kanalına PIN'le** veya kanal açıklamasına yapıştır:
   ```
   📊 Tasarım durumu için tıkla 👉 [link]
   ```
5. Step: "Send a message" → DM
6. Publish

**Avantaj:** Klavye yerine tek tık.
**Dezavantaj:** Pin'lenmiş mesajı görmek gerekiyor.

### C. "When an emoji reaction is used"

Pin'lenmiş bir mesaja `❓` veya `🤔` reaction eklenince tetiklenir.

1. Trigger: **"When an emoji reaction is used"**
2. Channel: `#benseno-grafik`
3. Specific message: pin'lenen ana mesajı seç
4. Emoji: `❓` veya `:question:`
5. Step: DM gönder

**Avantaj:** Sürükle-bırak benzeri kolay UX.
**Dezavantaj:** Pin'lenecek bir mesaj gerekiyor.

### D. Custom Slack App (geliştirici)

Slash command (`/durum`) için real-time çözüm:

1. https://api.slack.com/apps → "Create New App" → "From scratch"
2. App name: `Benseno Design Bot`, workspace: Benseno
3. **Slash Commands** → `/durum` → Request URL: Cloud Function/Vercel endpoint
4. **Install to Workspace**
5. Backend (Node.js/Python) yaz

**Avantaj:** `/durum` real-time çalışır, parametrelere açık (örn. `/durum aylin`).
**Dezavantaj:** Geliştirici desteği gerekir, hosting maliyeti.

---

## 🎯 Hangi Yöntemi Seçmeliyim?

| Yöntem | Kurulum | UX | Parametreli sorgu | Plan gereksinimi |
|---|---|---|---|---|
| **A. Keyword** ✅ | 5 dk | Yaz: `durum` | Hayır | Ücretsiz dahil tüm planlar |
| B. Link | 5 dk | Pin'lenmiş linke tıkla | Hayır | Tüm planlar |
| C. Emoji | 5 dk | Pin'e ❓ reaction | Hayır | Tüm planlar |
| D. Custom App | 1-2 saat | `/durum [param]` | Evet | Tüm planlar (hosting bedava olabilir) |

**Önerim:** **Yöntem A (Keyword)** — En basit, slash komutla %95 aynı UX.

---

## ⚠️ Yaygın Sorunlar

| Sorun | Çözüm |
|---|---|
| **"From slash command" trigger görünmüyor** | Slack 2024 sonu güncellemesinde kaldırıldı. Yöntem A (keyword) kullan. |
| **Keyword trigger tetiklenmiyor** | Doğru kanalı seçtin mi? Workflow publish edildi mi? Slack uygulamasını yeniden başlat (Ctrl+R). |
| **Workflow yayınlanmıyor** | Mesaj içinde olmayan emoji veya bozuk markdown var olabilir. Mesajı sadeleştir. |
| **Bot mesajı geliyor ama içerik bozuk** | Backtick'li code block (` ``` `) kullanırken, içeride başka backtick olmamasına dikkat et. |
| **Hangi keyword trigger tetiklendi belirsiz** | Birden fazla keyword'de aynı mesaj çıkar. Sorun çıkarsa workflow kopyalayıp keyword'e göre özelleştir. |

---

## 📈 İleri Seviye Geliştirmeler

Keyword trigger'ı genişletebilirsin:

### Çoklu kanal
Tüm marka kanallarında çalıştırmak için: trigger'da channel = "All channels".

### Çoklu keyword senaryoları
Farklı keywordlere farklı yanıt:
- `durum` → ana sistem bilgisi
- `brief nasıl` → sadece brief format rehberi
- `kim müsait` → tasarımcı yoğunluk durumu

Her biri için ayrı workflow oluştur. 5 dakika.

### Conditional logic (Slack Pro+)
"If" branch ile mesajı tetikleyene göre farklı yanıt:
- Editör mü → editör rehberi
- Tasarımcı mı → reaction rehberi
- Yönetici mi → metrik özeti

---

**Sorun yaşarsan** ekran görüntüsü paylaş — hangi adımda takıldığına göre özel çözüm sunarım.
