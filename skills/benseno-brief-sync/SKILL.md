---
name: benseno-brief-sync
description: v7.4 · Phase 7 — Brief Sync (her 30 dk · :15/:45). Smart Assign + Thread Özet + Revizyon Tahmini + Force-Close + Hayalet Tespit. Token tasarrufu için anlık tetiklemeden döndü.
---

# Benseno — Brief Sync v7.4 (30dk döngü · Phase 7 tam özellik)

## ⚡ CHANGE LOG v7.4
- **Cron:** `15,45 8-17 * * 1-5` (her 30 dk, :15 ve :45)
- v7.3'teki "her dakika fast-path probe" KALDIRILDI — token tasarrufu için
- Smart Assign önerisi sıradaki 30 dk run'da gelir (max gecikme 30 dk)
- Tüm Phase 7 özellikleri (Force-Close, Hayalet Tespit, Thread Özet, Revizyon Tahmini) aynı
- Sabah Raporu 08:30 ile çakışmaz (Brief Sync 8:15 ve 8:45'te çalışır)

## SABİTLER
```
CANVAS_ID = F0B1B6XUD44
ARCHIVE_CANVAS_ID = (Canvas footer'dan)
BRAND_BOOK_CANVAS_ID = F0B2ANKBBFV
LESSONS_LEARNED_CANVAS_ID = F0B2H49SXPC
TEMPLATES_CANVAS_ID = F0B2F2REETG
GRAFIK_CHANNEL_ID = C02SZRJGY0M
TIMEZONE = Europe/Istanbul
PRIMARY_CALENDAR = gorkem@benseno.com.tr
# DRIVE_FOLDER_ID DEPRECATED — create_file'da parentId verme.
```

## 3 DEPARTMAN
**🎨 Tasarım (7, 📋):** Aylin (U0AN6DD79M0), Aykut (U06J26R1XCJ), Hasan Serdar (U09BFPBKQG7), Beyza (U06J4L6AVHS), İpek 🎯Lead (U055EDESLSE), İrem (U0AK8U7L57F), Serhat (U08HLMHTGEL)
**✍️ Editör (8, ✍️):** Cansu 👑 (U4XCE3532), erdem 🏅 (U02SZQDAFPF), Eda T (U09BZHR25NG), Eda A (U07PV0RA9L2), Melis (U08NQJ27G5S), Aylin C (U05PP70GQTX), Buse (U063T8M5HL4), Simge (U0AAC3YK20G)
**🤖 AI (1, 🤖):** Eren (U0AP31SAA1W)
**👑 Yönetici:** Görkem (U030C48PL23), Reyhan (UD96GH76E), Cansu, erdem, İpek

## CANVAS YAPISI (13 sütun)
Aktif: # | Öncelik | Departman | Marka | İş | Atananlar | Editör | Deadline | Saat | Durum | Rev | Geçmiş | Slack
Tamamlanan: 12 sütun

**Atananlar:** virgül-ayrılmış `<@U1>(lead),<@U2>(C),<@U3>(R)`
**Geçmiş tag'ler:** `[REV:N]` `[E:M5]` `[AUTO_ASSIGN_DEADLINE:ts]` `[SAT:N]` `[GHOST_NOTIFIED:tarih]` `[THREAD_TS:ts]`

**Durum:** ⛔→blocked · hepsi ✅→done · 1+👀→review · 1+🎨→design · yok→queue · 🔒→done

## BRIEF FORMAT
`{📋/✍️/🤖} İş, 🔴/🟠/🟡/🟢, deadline, @kişi[(rol)] [opsiyonlar]`

- Roller: `(lead)/(L)/(C)/(R)` · Akış: boşluk paralel · `>` sıralı · Timeout: `(timeout:Xh)` · Alias: `@bauhaus-ekip`
- Smart Assign: boş veya `@auto` → P7-C1 skor → öneri sıradaki :15/:45 run'da gelir

## ADIM ADIM

Bkz. Cowork üzerindeki canlı SKILL.md (`/Users/gorkemkaya/Documents/Claude/Scheduled/benseno-brief-sync/SKILL.md`).
İçerik tam olarak senkronlanır.

## Şablonlar 1-17
1. SLA İhlali 24h+
2. Yeni Brief
3. Kutlama
4. Bottleneck
5. Dengesizlik
6. Müşteri Memnuniyeti
7. Aşırı Yoğunluk
8. Brief Eksik Bilgi
9. Lessons İsteği
10. Blocker
11. Sıralı Akış Devir
12. Sessiz Onay Hatırlatma
13. Sessiz Onay Verildi
14. Saatlik Güncelleme
15. Smart Assign Önerisi
16. Yüksek Revizyon Uyarısı
17. Hayalet İş Bildirimi

## Phase 7 Özellikleri
- **P7-C1 Smart Assign 2.0:** 4-faktörlü skor + 30 dk timeout
- **P7-C2 Thread Özetleri:** Haiku 3-madde
- **P7-C3 Revizyon Tahmini:** marka×tip ortalama
- **P7-fix4 Force-Close:** 🔒 reaction veya thread komutu
- **P7-fix5 Hayalet İş Tespiti:** 4-koşullu auto-detect

## Maliyet
- 20 run/gün · ortalama 30-60 saniye · ~$1-3/gün

> ⚠️ Bu özet kopyadır. Canlı içerik Cowork üzerinde:
> `/Users/gorkemkaya/Documents/Claude/Scheduled/benseno-brief-sync/SKILL.md`
