# Benseno Tasarım Sistemi

> Slack + Cowork tabanlı 3 departmanlı (Tasarım · Editör · AI) iş takip + otomasyon sistemi
> **Versiyon:** v7.3 · **Phase:** 7 — AI Derinleşmesi · Anlık Tetikleme

---

## 🎯 Sistem Ne Yapıyor?

Benseno'nun günlük iş akışını **otomatize** eder:

1. **Editör** marka kanalına brief yazar → sistem 1 dakika içinde algılar
2. **Smart Assign** uygun tasarımcıyı önerir (4 faktörlü skor)
3. **Reaction'lar** ile durum güncellenir (🎨 başla · 👀 revize · ✅ bitir)
4. **Canvas + Dashboard** her dakika senkronize
5. **Yöneticilere** sabah özet + olay-bazlı DM

**Hedef:** Editör zaman kaybetmesin, tasarımcı işine odaklansın, yönetici anomalileri görsün.

---

## 👥 Ekip (16 kişi)

| Departman | Sayı | Üyeler |
|---|---|---|
| 🎨 Tasarım | 7 | Aylin, Aykut, Hasan Serdar, Beyza, İpek (🎯 Lead), İrem, Serhat |
| ✍️ Editör | 8 | Cansu (👑 Direktör), erdem (🏅 Lead), Eda T, Eda A, Melis, Aylin C, Buse, Simge |
| 🤖 AI | 1 | Eren Mahzunlar |
| 👑 Yönetici (rol) | 5 | Görkem, Reyhan, Cansu, erdem, İpek |

---

## 🏗️ Mimari Bileşenler

```
┌────────────────────────────────────────────────────┐
│                  SLACK CANVAS                      │
│           (F0B1B6XUD44 — merkezi tablo)            │
│                                                    │
│  📋 Aktif İşler · ✅ Tamamlananlar · 💬 Özetler    │
└──────────────┬───────────────────────────┬─────────┘
               │                           │
   ┌───────────▼──────────┐    ┌──────────▼──────────┐
   │   Brief Sync v7.3    │    │     Dashboard       │
   │   (Cowork scheduled) │    │   (HTML artifact)   │
   │  Her dakika çalışır  │    │  17 sekme · 4806    │
   │                      │    │  satır JS           │
   │  Probe → karar       │    │                     │
   │  :15/:45 heavy ops   │    │  :15/:45 Drive'a    │
   │                      │    │  yüklenir           │
   └──────────────────────┘    └─────────────────────┘
```

---

## 📁 Dosya Haritası

```
Tasarım Takvimi/
├── README.md                                ← Bu dosya
├── CHANGELOG.md                             ← Versiyon geçmişi
│
├── dashboard-main.html                      ← Birleşik dashboard (4806 satır)
│
├── Benseno-Sistem-El-Kilavuzu-v7.3.pdf      ← El kılavuzu (37 sayfa)
├── Benseno-Sistem-El-Kilavuzu-v7.2.pdf      ← Önceki sürüm (yedek)
├── Benseno-Sunum-v7.3.pptx                  ← Sunum dosyası (29 slide)
│
├── dashboard-2026-05-12-1009.html           ← Brief Sync üretimi (saatlik snapshot)
│   (eski snapshot'lar — son 30 gün)
│
└── archive/                                 ← Eski/arşiv dosyalar
    ├── COWORK-LISTS-MIGRATION-PROMPT.md     ← Slack Lists tabanlı eski mimari
    ├── N5-BRIEF-SYNC-RICH-CARD-PROMPT.md    ← N5 patch (Brief Sync'e dahil edildi)
    ├── SLACK-DURUM-KURULUM.md               ← /durum komutu manuel kurulum
    └── T4-ILHAM-PANOSU-KURULUM.md           ← İlham Panosu kurulum
```

---

## 🤖 Scheduled Tasks (Cowork'te)

5 aktif task:

| Task | Frekans | Görevi |
|---|---|---|
| **benseno-brief-sync** | Her dakika (08:00-17:59) | Fast-path probe + :15/:45 heavy sync |
| **benseno-gunluk-performans** | Hafta içi 08:30 | Sabah Raporu: kanal mesajı + 5 yönetici DM + 16 günaydın DM |
| **benseno-haftalik-retrospektif** | Cuma 17:00 | Geçen haftanın AI analizi |
| **benseno-aylik-strateji** | Ay sonu 17:00 | Yöneticilere stratejik PDF |
| **benseno-onboarding** | Manuel | Yeni kişi 5 günlük rehber |

2 disabled (eski, geri yüklenmemeli): `benseno-saatlik-ozet`, `benseno-gunaydin-dm`

---

## 🚀 Hızlı Başlangıç

### Editör için
```
📋 Banner tasarımı, 🔴, bugün 14:00, @auto
```
Sonra Smart Assign önerisine ✅ reaction ekle. Bitti.

### Tasarımcı için
Brief mesajına reaction:
- 🎨 başla
- 👀 revize bekliyor
- ✅ tamam

### Yönetici için
Her sabah 08:30'da DM gelir. Dashboard'a `https://[mini-pc-url]/dashboard/` adresinden eriş.

### Force-close yetkin
Eğer lead/editör/yöneticiysen, herhangi bir işi 🔒 reaction ile kapatabilirsin.

---

## 📚 Detaylı Dokümantasyon

- **El Kılavuzu (PDF):** `Benseno-Sistem-El-Kilavuzu-v7.3.pdf` — 4 rol için adım adım, 37 sayfa
- **Sunum (PPTX):** `Benseno-Sunum-v7.3.pptx` — Toplantı için, 29 slide, görsel ağırlıklı
- **Slack Canvas'lar:**
  - [Ana İş Takip](https://benseno.slack.com/docs/T4Y3R6RAN/F0B1B6XUD44)
  - [Marka Kitabı](https://benseno.slack.com/docs/T4Y3R6RAN/F0B2ANKBBFV)
  - [Lessons Learned](https://benseno.slack.com/docs/T4Y3R6RAN/F0B2H49SXPC)
  - [Templates](https://benseno.slack.com/docs/T4Y3R6RAN/F0B2F2REETG)

---

## 🔧 Yapılandırma (Cowork)

Bu sistem **Cowork Mode** üzerinde çalışır (Claude Desktop App). Skill'ler:

- `/Users/gorkemkaya/Documents/Claude/Scheduled/benseno-brief-sync/SKILL.md`
- `/Users/gorkemkaya/Documents/Claude/Scheduled/benseno-gunluk-performans/SKILL.md`
- `/Users/gorkemkaya/Documents/Claude/Scheduled/benseno-haftalik-retrospektif/SKILL.md`
- `/Users/gorkemkaya/Documents/Claude/Scheduled/benseno-aylik-strateji/SKILL.md`
- `/Users/gorkemkaya/Documents/Claude/Scheduled/benseno-onboarding/SKILL.md`

MCP connector'ları (Slack, Google Drive, Google Calendar) Cowork üzerinden yetkilendirilmiş.

---

## 🛠️ Sorun Giderme

| Sorun | Çözüm |
|---|---|
| Brief yazdım, sistem yakalamadı | 1 dakika bekle; #marka-* kanalında ve emoji (📋/✍️/🤖) ile başladığından emin ol |
| Tasarımcıya iş atanmamış | Smart Assign önerisini bekle (1 dk içinde gelir), ✅ ile onayla |
| İş tamamlandı ama Canvas ⏳ | Atananlardan biri ✅ atmamış — 🔒 reaction ile force-close (yetki gerekir) |
| Dashboard güncellenmiyor | Heavy ops sadece :15 ve :45'te çalışır; max 30 dk bekle |

Detaylı troubleshooting için **PDF Kılavuz** sayfa 31-32'ye bak.

---

## 🌱 Phase 8 Planı (Gelecek)

- AI Mockup (C4) — brief metninden referans görsel
- Mini PC hosting + GitHub Pages yedek
- Müşteri tarafı portal (markaya özel filtre)
- Slack Events API (true real-time)

---

## 📞 İletişim

Sistem soruları + bug raporları: **@Görkem** (Slack DM)

---

*Sistem Cowork Mode + Anthropic Claude Sonnet 4.6 ile otomatize edilmiştir.*
*Repo (varsa): [GitHub](https://github.com/) — proje GitHub'a taşındığında link eklenecek.*
