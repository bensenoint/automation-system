# Versiyon Geçmişi

## v7.3 · Phase 7 — Anlık Tetikleme (12 Mayıs 2026)

### Yeni
- ⚡ **Anlık tetikleme:** Brief Sync her DAKİKA fast-path probe çalıştırır
- Yeni brief gecikmesi: 30 dk → **max 1 dk**
- 3 mod: SKIP (~95%, ~3sn) / LIGHT (~5%, ~10sn) / HEAVY (:15 ve :45)
- Heavy ops sadece :15/:45'te (Canvas full replace, Drive upload, Thread Özet)

### Düzeltmeler
- 5 cron collision senkronizasyon problemi (08:30 çakışması)
- Hash deeplink race condition (STATE.jobs henüz yokken)
- Grid.js dark mode header görünmezlik
- C2 Haiku retry semantiği (`[THREAD_TS:RETRY]`)
- Thread Özet parse regex emoji boundary

### Doküman
- PDF Kılavuz v7.3 (37 sayfa) yayında
- PPTX Sunum v7.3 (29 slide) yayında

---

## v7.2 · Phase 7 (10 Mayıs 2026)

### Yeni
- 🔒 **Force-Close mekanizması:** Lead/editör/yönetici → reaction veya komut
- 👻 **Hayalet İş tespiti:** 4 koşullu auto-detect + Şablon 17
- Şablon 15, 16, 17 (Smart Assign, Yüksek Rev, Hayalet)
- Thread Özet bölümü Canvas'ta (P7-C2)
- `[GHOST_NOTIFIED]`, `[AUTO_ASSIGN_DEADLINE]`, `[THREAD_TS]` etiketleri

### Düzeltmeler
- 7 regresyon fix (P7-fix1..fix7)
- DRIVE_FOLDER_ID DEPRECATED (Cowork drive.file scope kısıtlaması)

---

## v7.0-v7.1 · Phase 7 AI Derinleşmesi (8-9 Mayıs)

### Yeni
- **P7-C1 Smart Assign 2.0:** 4-faktörlü skor (marka uzm + müsaitlik + memnuniyet + style match)
- **P7-C2 Thread Özet:** Haiku ile 3-madde özet (📌/🚧/🎯)
- **P7-C3 Revizyon Tahmini:** Marka × tip ort. rev hesap, ≥2.5 → Editör DM
- 10 dk timeout sonrası otomatik atama
- Şablon 15 ve 16
- Smart Assign timeout izleme (`[AUTO_ASSIGN_DEADLINE]`)

---

## v6.0 · Phase 6 — UX İyileştirme (8 Mayıs)

### Yeni
- 9 dashboard enhancement: ⌘K arama · 🔔 bell · ⭐ saved views · 🌓 dark mode · #URL hash · CSV export · 🎯 KPI editor · 📅 heatmap · 🎨 reaction tooltips
- 17 sekme → 12 görünür + ⋯ Daha fazla menüsü
- Genel Bakış'a 3-departman Kalite Skor kartı
- 3-departman Kalite Skoru (sadece editör değil, tüm depts)
- Mobile sticky filter + responsive cards

### Phase 6.5 fix paketleri
- Hash deeplink race
- Filter dept trim
- Genel Bakış skor kartı initial load
- Grid.js dark mode

---

## v5.0 · Phase 5 — Birleştirme (5 Mayıs)

### Yeni
- **Pano + Reports → tek dashboard** (17 sekme: 7 Operasyon + 10 Raporlar)
- Ekip Matrisi 16 kişi × marka (önceden 7 tasarımcı)
- Yönetici Sekmesi 3-departman geneli
- Tarih aralığı filter (Bu hafta / Geçen hafta / Bu ay / vs)
- Brief Sync tek dashboard upload (önceden 2 dosya)

### Disabled tasks
- `benseno-saatlik-ozet` (brief-sync'e entegre)
- `benseno-gunaydin-dm` (gunluk-performans'a entegre)

---

## v4.0 · Phase 4 — Konsolidasyon (4 Mayıs)

### Yeni
- 7 scheduled task → 5 (saatlik özet + günaydın DM birleştirildi)
- Sabah Raporu (08:30): kanal + 5 yönetici DM + 16 günaydın DM

---

## v3.0 · Phase 3 — Multi-Assignee (3 Mayıs)

### Yeni
- Birden fazla atanan: `@A @B @C`
- Roller: `(lead) (C) (R)`
- Sıralı akış: `@A > @B`
- Paralel akış: boşluk/`+`
- Timeout: `(timeout:24h)` — sessiz onay
- Ekip alias: `@bauhaus-ekip`
- Tamamlanma kuralı: TÜM atananlar ✅
- Şablon 10 (Blocker) + Şablon 11 (Sıralı Devir) + Şablon 12-13 (Sessiz Onay)

---

## v2.0 · Phase 2 — Çoklu Canvas (2 Mayıs)

### Yeni
- Brand Book Canvas (F0B2ANKBBFV) — her marka için renk/font/ton
- Lessons Learned Canvas (F0B2H49SXPC) — geçmiş işten dersler
- Templates Marketplace (F0B2F2REETG) — hazır şablonlar
- İlham Panosu (Drive klasör) — `ilham {url}` komutu
- Onboarding Bot — 5 günlük yeni tasarımcı rehberi

---

## v1.5 · 3-Departman Genişletme (1 Mayıs)

### Yeni
- 📋 → Tasarım, ✍️ → Editör, 🤖 → AI 3 ayrı brief tipi
- Eren (AI) sisteme dahil
- Dashboard 3 departman eşit detay
- Departman bazlı KPI ve filter

---

## v1.0-v1.7 · Phase 1 — İlk Sürüm (1-3 Mayıs)

### Yeni
- Slack Canvas + Birleşik Dashboard kurulumu
- Brief Sync scheduled task (her 30 dk)
- 5 yönetici + 16 ekip üyesi
- M1-M25 mini özellikleri (akıllı atama, brief kalite, anomali tespiti, vb.)
- B1-B4: Auto-assign, quality score, stale alert
- C1-C4: Trend, anomali, capacity forecast, marka kârlılık
- E1-E4: Cleanup, filter persist, PDF export, year-rollover
- A1-A4: Editör analizi, SLA uyarısı, saatlik özet
- N1-N5: Dashboard UI iyileştirme (Gallery, Filter UI, Mobile, Polish, Rich Card)

---

## Phase Master Map

| Phase | Tarih | Kapsam | Sonuç |
|---|---|---|---|
| Phase 1 | 1-3 May | Kurulum + 25 mini özellik | İlk çalışır sistem |
| Phase 1.5 | 1 May | 3-departman genişletme | Eren + 3 brief tipi |
| Phase 2 | 2 May | Çoklu Canvas + Onboarding | 4 Canvas + bot |
| Phase 3 | 3 May | Multi-assignee | Lead/C/R + sıralı/paralel |
| Phase 4 | 4 May | Task konsolidasyon | 7 → 5 task |
| Phase 5 | 5 May | Dashboard birleştirme | 17 sekme tek dashboard |
| Phase 6 | 8 May | 9 UX enhancement | ⌘K, bell, dark, vs |
| Phase 6.5 | 8 May | Cleanup + regresyon fix | Tabular polish |
| **Phase 7** | **8-12 May** | **AI Derinleşmesi + Anlık** | **Smart Assign, Thread Özet, v7.3** |
| Phase 8 (gelecek) | - | AI Mockup + Mini PC hosting | TBD |

---

*Sistem hâlâ aktif geliştiriliyor. Phase 8'e geçmeden önce 2 hafta pilot çalıştırma planı var.*
