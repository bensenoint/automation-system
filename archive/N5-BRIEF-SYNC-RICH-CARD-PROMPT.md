# N5: Brief Sync — Zengin Kart Mesaj Formatı

> Bu dosya `benseno-brief-sync` scheduled task prompt'una yeni "Zengin Kart Formatı" bölümünü ekler.
> Mevcut prompt'u açıp aşağıdaki şablonu **`## SLACK SHORTCODE` ile `## ADIM ADIM` arasına** yapıştır.

## 🆕 N5: ZENGİN KART FORMATI (Slack kanal mesajları)

**TÜM `slack_send_message` çağrılarında** (DM dahil) düz metin yerine **zengin kart düzeni** kullan. Format:

- Başlık satırı (emoji + bold ana mesaj)
- Boş satır
- İçerik bloğu — tablolar `|` ile, liste `•` ile
- Boş satır
- Context satırı (tarih · link · küçük not)

### Şablon 1: SLA BREACH 24h+ (kanal)
```
🚨 *SLA İhlali — 24 saatten uzun bekleyen iş*

> 📋 *{Marka} — {İş açıklaması}*
> 👤 Atanan: <@{USERID}> · ✍️ Editör: <@{USERID}>
> ⏰ Brief: {tarih} · Bekleme: *{hours}h*
> 🔴 Öncelik: {Acil/Yüksek/Normal/Düşük}

📊 [Pano]({drive_pano_link}) · 🔗 [Brief mesajı]({slack_link})
```

### Şablon 2: Yeni Brief Bildirimi (yöneticiye DM ya da kanal not)
```
✨ *Yeni Brief Eklendi* · #{N}

🏷️ *{Marka}*  ·  🔴 *{Öncelik}*
📝 {İş açıklaması}

👤 *Atanan:* <@{USERID}>  ·  ✍️ *Editör:* <@{USERID}>
📅 *Deadline:* {tarih}{varsa saat}  ·  ⏱️ *Tahmini:* ~{hours}h

🎨 başla · 👀 revize · ✅ bitir → mesaja reaction ekle

🔗 [Pano]({drive_pano_link}) · [Brief mesajı]({slack_link})
```

### Şablon 3: Kutlama (M18) — kanala
```
🎉 *İyi iş <@{USERID}>!*

✅ *{Marka} — {İş}* tamamlandı.
⏱️ Süre: *{Xh}* · ↻ Revizyon: {N} · 🔥 Streak: {gün} gün

> {Kişiselleştirilmiş not — örn. "Üst üste 3. acil işin, helal olsun!"}

📊 [Pano]({drive_pano_link})
```

### Şablon 4: Bottleneck Transparency (Pzt/Çar/Cum 09:00) — kanala
```
🚧 *Bottleneck Raporu — {tarih}*

24 saatten uzun süredir bekleyen *{N} iş* var:

| # | Marka | İş | Atanan | Bekleme |
|---|---|---|---|---|
| 1 | {Marka} | {İş} | <@{USERID}> | {Xh} |
| 2 | … | … | … | … |

💡 *Aksiyon:* Editörlerle önceliklendirme toplantısı düşünülmeli.

📊 [Pano]({drive_pano_link}) · ✍️ [Brief'leri gözden geçir]({canvas_link})
```

### Şablon 5: İş Yükü Dengesizliği (kanal uyarısı)
```
⚖️ *İş Yükü Dengesizliği*

🔴 *{İsim}* — {N} aktif iş · *{M} acil*
🟢 *{İsim}* — {K} aktif iş · *Müsait*

Fark: *{N-K} iş*. Yeniden dağıtım öneriliyor.

📊 [Pano]({drive_pano_link})
```

### Şablon 6: Müşteri Memnuniyeti İsteği (M14) — DM
```
⭐ *Geri Bildirim İsteği*

✅ *{Marka} — {İş}* tamamlandı (süre: {Xh}).

Müşteri memnuniyetini değerlendir:
1️⃣  2️⃣  3️⃣  4️⃣  5️⃣

Bu mesaja `:star:` + 1-5 arası rakam reaction ekle.
```

### Şablon 7: 6+ Aşırı Yoğunluk Uyarısı (kanal)
```
⚠️ *Aşırı Yoğunluk Uyarısı*

🔴 *{İsim}* — *{N} aktif iş* (eşik: 6)

Yeni iş atanmamalı (acil hariç). Yeniden dağıtım için editörlerle koordine ol.

📊 [Pano]({drive_pano_link})
```

### KURALLAR
- **Linkleri her zaman** `[metin](url)` formatında ekle — düz URL koyma.
- **Kullanıcı mention** `<@{USERID}>` (isim değil) — clickable.
- **Kanal mention** `<#{CHANNEL_ID}|isim>`.
- **Tarihler** TR formatında: "5 Mayıs 14:30" veya "5/5 14:30".
- **Tablolar 4 sütundan az** — Slack'te dar.
- **`>` blockquote** ile vurgu (max 3 satır).
- **Emoji başta + bold başlık** her mesajda.
- **Context satırı** (en altta) **link kümesi** içersin.
- DM'lerde context satırını koy, kanal mesajlarında zorunlu değil.
- Eski düz metin formatı (örn. `🚨 SLA BREACH 24h+: ...`) **kullanma** — yukarıdaki şablonlardan birini kullan.
- Boş satırlarla bloklar arası nefes verir görsel hiyerarşi sağla.

---

## ADIM-ADIM Eşleştirme (mevcut prompt güncellemesi)

Mevcut prompt'taki şu noktaları zengin kart şablonlarına eşleştir:

| Mevcut adım | Yeni şablon |
|---|---|
| Adım 2 — Yeni brief eklenince | **Şablon 2** (Yeni Brief Bildirimi) |
| Adım 3 — ✅ → memnuniyet sor | **Şablon 6** (Müşteri Memnuniyeti) |
| Adım 4 — Tamamlananlara taşı (kutlama) | **Şablon 3** (Kutlama) |
| Adım 5 — 24h SLA breach kanala | **Şablon 1** (SLA İhlali) |
| Adım 6 — Bottleneck Pzt/Çar/Cum | **Şablon 4** (Bottleneck Raporu) |
| Adım 12 — 6+ aşırı yoğunluk | **Şablon 7** (Aşırı Yoğunluk) |
| Adım 12 — 3+ iş farkı | **Şablon 5** (İş Yükü Dengesizliği) |

## NASIL UYGULARIM?

1. Slack'te Cowork sidebar'ında bu mesajı yaz: **"benseno-brief-sync prompt'unu güncelle: zengin kart formatını ekle"**
2. Veya Cowork'te `/scheduled` ile task listesini aç → benseno-brief-sync düzenle → bu dosyanın içeriğini ilgili bölüme yapıştır.
3. Save sonrası bir sonraki sync (max 30 dk içinde) yeni format ile mesaj göndermeye başlar.

---

**Tarih:** 7 Mayıs 2026 · **Versiyon:** N5 v1
