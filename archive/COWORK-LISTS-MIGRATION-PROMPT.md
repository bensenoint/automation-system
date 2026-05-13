# Benseno Tasarım — Slack Lists Tabanlı İş Takip Sistemi

## Cowork'e Sıfırdan Kurulum Prompt'u

> Bu prompt Lists-native bir sistem kurmak için yazılmıştır. Slack'in 2024-2025'te tanıttığı Lists yapısının **tüm yeteneklerini** (linked records, formula fields, rollup, multi-view, workflow trigger, form input, per-row thread, native field types) tam kullanır. Mevcut bir Canvas-tabanlı sistem yoktur, sıfırdan kurulacak.

---

## 1. ŞİRKET BAĞLAMI

**Benseno** dijital ajansında 2 ekip çalışıyor:
- **Tasarım Ekibi** (7 kişi) — görsel/video/animasyon üretir
- **Editör Ekibi** (8 kişi) — müşteri istekleri için brief yazar, tasarımcılarla koordine eder

**Mevcut iş akışı:**
1. Müşteri editör'e iş ister
2. Editör marka kanalında brief yazar
3. Tasarımcı işi yapar
4. Müşteriye sunulur, revizyon alınır
5. Onay sonrası teslim

**Altyapı:**
- Slack Business+ (Lists, Workflow Builder, Canvas dahil)
- Google Workspace (Calendar, Drive)
- Mesai: 08:00–17:30 (Pzt-Cum, Europe/Istanbul)
- Claude Teams + Cowork (sistem kurulum ortamı)

---

## 2. PROJENİN HEDEFLERİ

### Operasyonel
1. Her brief'in tek bir gerçek kaynağı (single source of truth) olsun — kayıp/yanlış anlama bitsin
2. Tasarımcı iş yükü adil dağılsın — tek kişiye yığılma önlensin
3. Acil işler **anında** yöneticilere görünsün
4. Revizyon ve teslim süreleri ölçülebilir olsun
5. Brief'in formatı zorlanmadan doğru olsun (form-based input)

### Stratejik
6. Müşteri başına **kâr-zarar** netleşsin (saat × ücret hesabı)
7. Marka karakteristiği öğrenilsin (revizyon yoğunluğu, süre paterni)
8. Tasarımcı ve editör performansı **objektif metriklerle** ölçülsün
9. Yöneticiler ekiple ilgili **erken sinyalleri** (yorgunluk, dengesizlik, kalite düşüşü) görsün
10. Müşteri tarafı opsiyonel **şeffaf görünürlük** alabilsin

### Teknik
11. Mobile-first deneyim (tasarımcılar mobile'dan da kullanır)
12. Manuel veri girişi minimum (formula, rollup, lookup ile auto-fill)
13. Real-time değişim (workflow trigger — polling YOK)
14. Multi-view aynı veriden (Tablo, Kanban, Takvim, Gallery, Form)
15. Müşteri/finans/lessons learned/şablon hepsi entegre

---

## 3. EKİP VE KANAL BİLGİLERİ (SABİT VERİLER)

### Tasarım Ekibi
| İsim | Slack ID | Yetenek | Lead |
|---|---|---|---|
| Aylin Tozkoparan | `U0AN6DD79M0` | Mid | |
| Aykut Arslan | `U06J26R1XCJ` | Senior | |
| Hasan Serdar Arda | `U09BFPBKQG7` | Mid | |
| Beyza Tosun | `U06J4L6AVHS` | Mid | |
| **İpek Akdeniz** | `U055EDESLSE` | Senior | 🎯 Lead |
| İrem Özkan | `U0AK8U7L57F` | Mid | |
| Serhat | `U08HLMHTGEL` | Junior | |

### Editör Ekibi
| İsim | Slack ID | Rol |
|---|---|---|
| **Cansu Kazgan** | `U4XCE3532` | 👑 Direktör |
| **erdem akoğlu** | `U02SZQDAFPF` | 🏅 Editör Lead |
| Eda Tireli | `U09BZHR25NG` | Editör |
| Eda Ayral | `U07PV0RA9L2` | Editör |
| Melis | `U08NQJ27G5S` | Editör |
| Aylin Canel | `U05PP70GQTX` | Editör |
| Buse Gürbüzer | `U063T8M5HL4` | Editör |
| Simge Acar | `U0AAC3YK20G` | Editör |

### Yönetici Hiyerarşisi (5 kişi)
| Sıra | İsim | Rol | Slack ID |
|---|---|---|---|
| 1 | **Görkem Kaya** 👑 | Ajans Başkanı | `U030C48PL23` |
| 2 | **Reyhan Nur Pınar** ⭐ | Ajans Başkan Yardımcısı | `UD96GH76E` |
| 3 | **Cansu Kazgan** 🎖️ | Direktör | `U4XCE3532` |
| 4 | **erdem akoğlu** 🏅 | Editör Lead | `U02SZQDAFPF` |
| 5 | **İpek Akdeniz** 🎯 | Tasarımcı Lead | `U055EDESLSE` |

### Slack Altyapısı
```
WORKSPACE_ID = T4Y3R6RAN
TASARIM_KANAL = #benseno-grafik (C02SZRJGY0M, private)
```

### Marka Kanalları (19 marka — briefler buralardan başlar)
| Kanal | ID | Marka |
|---|---|---|
| #marka-bauhaus | `C4Y43AW2E` | Bauhaus |
| #marka-jnj-acuvue-me | `CCUS6KJG0` | JNJ Acuvue |
| #marka-jnj-vision-tr | `C4Y58FEUU` | JNJ Vision TR |
| #marka-splenda | `C02SZRFPARK` | Splenda |
| #marka-egosport | `C0ANY1ZMH2A` | Egosport |
| #marka-kuzeypet | `C03MCS7R0KB` | KuzeyPet |
| #marka-hasvet | `C081GAK936J` | Hasvet |
| #marka-gursoy | `CCVCC4KQU` | Gürsoy |
| #marka-tour2america | `C05J5PXBPGS` | Tour2America |
| #marka-vdm-petdent | `C0AQLPY4TUM` | VDM Petdent |
| #marka-kmr-serve | `C03M070G8HY` | KMR Serve |
| #marka-kmr-copic | `C0AJW8X06KB` | KMR Copic |
| #marka-kmr-marshmallow | `C099PUJB4QZ` | KMR Marshmallow |
| #marka-kmr-panfix | `C0A5CQ7RSJJ` | KMR Panfix |
| #marka-kmr-lamy | `CCVJ74S1G` | KMR Lamy |
| #marka-kmr-amos | `C01ERJUEECA` | KMR Amos |
| #marka-kzy-ferplast | `C01FFE7DYL8` | KZY Ferplast |
| #marka-kzy-supreme | `C05KKSV6EF7` | KZY Supreme |
| #marka-kzy-simplesolution | `C01F47Z7LSD` | KZY SimpleSolution |

### Google Workspace
```
PRIMARY_CALENDAR = gorkem@benseno.com.tr (Europe/Istanbul)
DRIVE_FOLDER_ID = 14gzFxG5gnigWLPh3Qc1pNTNS14u3BMMK
DRIVE_FOLDER_URL = https://drive.google.com/drive/folders/14gzFxG5gnigWLPh3Qc1pNTNS14u3BMMK
```

---

## 4. SLACK LISTS YETENEKLERI (KURULUM REFERANSI)

### Field Tipleri (kullanılacaklar)
| Tip | Kullanım yeri |
|---|---|
| **Text** (kısa) | İsim, başlık |
| **Long text** | Açıklama, notlar, ders cümleleri |
| **Number** | Saat, revizyon, sayı |
| **Currency** | Saatlik ücret, maliyet, gelir, kâr |
| **Percentage** | Acil oranı, kâr marjı |
| **Date** | Deadline, izin başlangıç |
| **Date + Time** | Brief açılma, başlama, bitiş |
| **Time** | Saatli teslim |
| **Person** (single) | Atanan tasarımcı |
| **Person** (multi) | Yedekler, ekip |
| **Status** (renkli pill) | Öncelik, Durum, Risk |
| **Single-select dropdown** | Marka, Yetenek seviyesi |
| **Multi-select** | Etiketler, uzmanlık |
| **Checkbox** | Lead mi, Onaylı mı |
| **Rating** (1-5 yıldız) | Müşteri memnuniyeti |
| **File/Attachment** | Brand book PDF, tasarım versiyonları |
| **URL** | Slack permalink, Drive link |
| **Email** | Müşteri email |
| **Linked record** (relationship) | Brief → Marka, Brief → Müşteri |
| **Lookup** (linked'den çek) | Marka adı, Müşteri adı |
| **Rollup** (linked'den toplam) | Bir markanın toplam saati |
| **Count** | Bir tasarımcının aktif iş sayısı |
| **Formula** | Maliyet = saat × ücret |
| **Auto-number** | Brief no |
| **Created time** | Otomatik timestamp |
| **Last modified** | Otomatik timestamp |
| **Last modified by** | Kim güncelledi |

### View Tipleri
- **Table** — Default tablo görünümü
- **Kanban** — Status field'ına göre sütunlar (sürükle-bırak ile durum değişimi)
- **Calendar** — Date field üzerinden takvim
- **Gallery** — File attachment'a görsel/kart
- **Timeline / Gantt** — Tarih aralığında çubuklar
- **Form** — Yeni satır eklemek için input formu
- **Pivot** — Aggregation tablosu (rollup ile)

### Workflow Trigger'ları
| Trigger | Ne zaman tetiklenir |
|---|---|
| **When item is created** | Yeni satır eklenir |
| **When item is updated** | Herhangi bir field değişir |
| **When field changes** | Belirli field (örn. Durum) değişir |
| **When status changes** | Status field belirli değere geçer |
| **On schedule** | Cron-tabanlı düzenli çalışma |

### Diğer Yetenekler
- Linked records (foreign key) — list'ler arası ilişki
- Filtering & sorting per view
- Per-row threads (Slack thread native)
- Activity log per row
- Field-level permissions (kim ne görür)
- View-level permissions (kim hangi view'a erişir)
- Bulk edit
- Form submissions → Lists API
- Embed in Canvas
- Export CSV / Google Sheets sync

---

## 5. LIST MİMARİSİ (12 LIST + İLİŞKİLER)

> 💡 Linked records sayesinde Brief'ler Marka'lara, Marka'lar Müşteri'ye, Brief'ler Tasarımcı/Editör'e bağlanır. Tek satır değiştirildiğinde rollup'lar otomatik güncellenir.

### LIST #1 — 🎨 Briefler (ana iş listesi)

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Brief No | Auto-number | Otomatik artan ID |
| İş Açıklaması | Text | 1-200 char, required |
| Marka | Linked record → Markalar | Required |
| Marka Adı | Lookup → Markalar.Marka Adı | Auto |
| Müşteri | Lookup → Markalar.Müşteri | Auto |
| Öncelik | Status | 🔴 Acil / 🟠 Yüksek / 🟡 Normal / 🟢 Düşük |
| Atanan | Linked record → Tasarımcılar | Required (smart-assign veya manuel) |
| Yedek Tasarımcı | Linked record → Tasarımcılar | Opsiyonel |
| Editör | Person | Auto-fill (form'u dolduran) |
| Editör (Linked) | Linked record → Editörler | Auto |
| Deadline | Date | Required |
| Saat | Time | Aynı gün teslim için opsiyonel |
| Tahmini Süre (saat) | Number | Editör tahmini, opsiyonel |
| Şablon | Linked record → Şablonlar | Opsiyonel — şablondan auto-fill |
| Durum | Status | 📥 Sırada / 🎨 Tasarımda / 👀 İç Onay / 🤝 Müşteri Onayı / ✅ Tamamlandı / ♻️ Yeniden Açıldı |
| Rev Sayısı | Number | Default 0 |
| Çalışılan Süre (saat) | Number | Manuel + auto-track |
| Maliyet | Formula | `Çalışılan Süre × Atanan.Saatlik Ücret` |
| Müşteri Faturası | Currency | Editör girer |
| Kâr | Formula | `Müşteri Faturası − Maliyet` |
| Kâr Marjı | Formula | `Kâr / Müşteri Faturası × 100` |
| Müşteri Memnuniyeti | Rating (1-5) | ✅ sonrası |
| Brief Mesaj URL | URL | Slack permalink (form'dan auto) |
| Tasarım v1 | File | İlk versiyon |
| Tasarım v2 | File | Revize sonrası |
| Tasarım v3 | File | İkinci revize |
| Final Tasarım | File | Müşteri onaylı |
| Brand Compliance Check | Checkbox | AI Vision review pass |
| SLA Durumu | Status | 🟢 OK / 🟡 4h / 🟠 8h / 🔴 24h+ breach |
| İlk Başlama Tarihi | Date+Time | Auto: ⏳→🎨 geçiş |
| Tamamlanma Tarihi | Date+Time | Auto: ✅ geçiş |
| Lessons Learned | Linked record → Dersler | ✅ sonrası eklenir |
| Onay Akışı | Status | Editor Review → Director Approval → Client Review → Approved |
| Etiketler | Multi-select | Story, Banner, Mailing, Video, Animation, Print |
| Created at | Created time | Auto |
| Last modified | Last modified | Auto |

**View'lar:**
- **Table** (default, yöneticiler için) — tüm field'lar
- **Kanban: Durum** — sürükle-bırak status değişimi (tasarımcılar)
- **Kanban: Onay Akışı** — yöneticiler için onay zinciri
- **Calendar: Deadline** — herkese açık
- **Timeline/Gantt: 2 hafta** — Atanan'a göre satırlar
- **Gallery: Final Tasarım** — görsel galerisi (müşteri tarafı)
- **Form: Yeni Brief** — editörler için input
- **Filtered: Bana atanan** (her tasarımcı kendisini görür)
- **Filtered: Acil işler** (Öncelik = 🔴)
- **Filtered: Bu hafta deadline**
- **Filtered: SLA breach**
- **Filtered: Müşteri onayı bekliyor**

### LIST #2 — 🏷️ Markalar

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Marka Adı | Text | Required, unique |
| Slack Channel | URL | Channel link |
| Channel ID | Text | C... |
| Müşteri | Linked record → Müşteriler | Required |
| Müşteri Email Domain'leri | Multi-text | `@bauhaus.com.tr`, `@bauhausgrubu.com` (Email-to-Brief AI için kritik) |
| Brief Email Whitelist | Multi-email | Brief gönderen müşteri kişileri |
| Otomatik Email Brief Aktif mi? | Checkbox | Bu marka için email-to-brief açık mı |
| Email AI Confidence Eşiği | Number (0-100) | Aşağısı manuel yönlendirme; default 70 |
| Logo | File | PNG/SVG |
| Ana Renkler | Multi-select / Text | Hex codes virgülle |
| Fontlar | Text | "Bauhaus 93, Roboto" |
| Ton | Multi-select | Profesyonel/Eğlenceli/Klasik/Modern/Lüks |
| Brand Book PDF | File | Marka kitap |
| Brand Book Notes | Long text | Önemli kurallar |
| Aktif Brief Sayısı | Count → Briefler (Marka=this, Durum≠✅) | Auto |
| Toplam Brief (lifetime) | Count → Briefler | Auto |
| Bu Ay Brief | Count (filtered by created_time bu ay) | Auto |
| Toplam Saat (bu ay) | Rollup → Briefler.Çalışılan Süre (sum) | Auto |
| Toplam Maliyet (bu ay) | Rollup → Briefler.Maliyet (sum) | Auto |
| Toplam Gelir (bu ay) | Rollup → Briefler.Müşteri Faturası (sum) | Auto |
| Aylık Bütçe | Currency | Müşteri sözleşmesi |
| Saatlik Ücret | Currency | Bu marka için saatlik fiyat |
| Bütçe Kullanım % | Formula | `Toplam Saat / (Aylık Bütçe / Saatlik Ücret) × 100` |
| Kâr Marjı (ay) | Formula | `(Gelir − Maliyet) / Gelir × 100` |
| Risk Seviyesi | Formula → Status | High if rev>2 OR overdue>0; Medium if urgent>50%; Low otherwise |
| Ortalama Revizyon | Rollup → Briefler.Rev Sayısı (avg) | Auto |
| Ortalama Memnuniyet | Rollup → Briefler.Müşteri Memnuniyeti (avg) | Auto |
| Tercih Edilen Tasarımcı | Linked record → Tasarımcılar | Manuel veya auto (en başarılı) |
| Notlar | Long text | Müşteriye özel kurallar |

**View'lar:**
- **Table** — tüm marka durumu
- **Gallery** — Logo + isim + risk seviyesi (görsel)
- **Filtered: Risk = Yüksek** — yöneticiler için flag
- **Filtered: Bütçe %80+** — müşteri faturalama uyarısı

### LIST #3 — 👥 Müşteriler

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Müşteri Adı | Text | Required (örn. "JNJ Türkiye", "Bauhaus AG") |
| Müşteri Kişisi | Text | Ana kontak ismi |
| E-posta | Email | |
| Telefon | Phone | |
| Slack Kullanıcı (varsa) | Person | Müşteri Slack guest |
| Markalar | Linked record → Markalar (multi) | Bu müşterinin tüm markaları |
| Toplam Brief | Rollup → Markalar.Toplam Brief (sum) | Auto |
| Toplam Gelir (lifetime) | Rollup → Markalar.Toplam Gelir (sum) | Auto |
| Aktif Sözleşme | Checkbox | |
| Sözleşme Başlangıç | Date | |
| Sözleşme Bitiş | Date | |
| Aylık Sabit Ücret | Currency | |
| Müşteri Portalı Linki | URL | Aşağıdaki opsiyonel custom dashboard |
| Memnuniyet Ortalaması | Rollup → Markalar.Memnuniyet (avg) | Auto |
| Notlar | Long text | |

**View'lar:**
- **Table** — tüm müşteriler
- **Filtered: Aktif sözleşme** — sadece çalışılanlar
- **Filtered: Sözleşme bitmek üzere** (Bitiş < +30 gün)
- **Sorted by Toplam Gelir** — VIP müşteriler

### LIST #4 — 🎨 Tasarımcılar

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| İsim | Text | |
| Slack Kullanıcı | Person | Required |
| Slack ID | Text | Auto from Person field |
| Yetenek Seviyesi | Status | 🌱 Junior / 🌿 Mid / 🌳 Senior |
| Lead mi? | Checkbox | İpek için ✓ |
| Saatlik Ücret | Currency | Gizli (sadece yönetici view) |
| Uzmanlık Etiketleri | Multi-select | Banner, Story, Mailing, Video, Animation, Print, Logo |
| Tercih Edilen Markalar | Linked record → Markalar (multi) | Geçmişten auto veya manuel |
| Aktif İş Sayısı | Count → Briefler (Atanan=this, Durum≠✅) | Auto |
| Bu Ay Tamamlanan | Count → Briefler (Atanan=this, Durum=✅, bu ay) | Auto |
| Toplam Çalışma Saati (lifetime) | Rollup → Briefler.Çalışılan Süre (sum) | Auto |
| Bu Ay Saat | Rollup (filtered) | Auto |
| Bu Ay Maliyet | Formula | `Bu Ay Saat × Saatlik Ücret` |
| Ortalama Revizyon | Rollup → Briefler.Rev (avg) | Auto |
| Zamanında Teslim % | Formula | %on-time / total |
| Ortalama Memnuniyet | Rollup → Briefler.Müşteri Memnuniyeti (avg) | Auto |
| Streak (gün) | Number | Manuel ya da scheduled task güncellemesi |
| Rozetler | Multi-select tags | "10+ İş", "50+ İş", "🔥 Streak", "⭐ 5 yıldız" |
| Yoğunluk | Formula → Status | 🟢 Müsait (0-1) / 🟡 Normal (2-3) / 🟠 Yoğun (4-5) / 🔴 Aşırı (6+) |
| İzin Tarihleri | Date Range | OOO için |
| Mood (haftalık) | Rating (1-5) | Pazartesi/Cuma anketi cevabı |
| Profil Resmi | File | Görsel |
| Notlar | Long text | Yönetici notları (gizli) |

**View'lar:**
- **Table** — tüm metrikler
- **Filtered: Yoğunluk = 🟢** — kim müsait
- **Filtered: İzinde** — bu hafta izinli
- **Gallery** — profil resimleri kartları
- **Sorted by Bu Ay Saat** — top performers

### LIST #5 — ✍️ Editörler

**Field'lar:** (benzer mantık)
| Field | Tip | Açıklama |
|---|---|---|
| İsim | Text | |
| Slack Kullanıcı | Person | |
| Rol | Status | Editör / Lead / Direktör |
| Aktif Brief | Count → Briefler (Editör=this, Durum≠✅) | Auto |
| Toplam Brief (lifetime) | Count | Auto |
| Bu Ay Brief | Count (filtered) | Auto |
| Acil Brief % | Formula | %🔴 of toplam |
| Ortalama Revizyon (yazdığı briefler) | Rollup → Briefler.Rev (avg) | Auto |
| Ortalama Brief→Başlama Bekleme (saat) | Formula | İlk 🎨 - Brief Created arasındaki avg |
| Tahmin Doğruluğu % | Formula | gerçek vs Tahmini Süre karşılaştırma |
| Müşteri Memnuniyet (yazdığı briefler) | Rollup → Briefler.Memnuniyet (avg) | Auto |
| Kalite Skoru (0-100) | Formula | `100 - (Rev penalty × 15) - (Bekleme penalty) - (Acil penalty)` |
| Çalıştığı Markalar | Multi-select / Linked records | Auto from history |
| Çalıştığı Tasarımcılar | Multi-select | Auto |
| İzin Tarihleri | Date Range | |
| Mood (haftalık) | Rating | |
| Notlar | Long text | |

**View'lar:**
- **Table** — leaderboard
- **Sorted by Kalite Skoru** — performans sıralaması
- **Filtered: Bu Ay Aktif** — sadece çalışan editörler

### LIST #6 — 🎯 Yöneticiler

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| İsim | Text | |
| Slack Kullanıcı | Person | |
| Rol | Status | Başkan / Yardımcı / Direktör / Lead |
| Hiyerarşi Sırası | Number | 1-5 |
| Erişim Seviyesi | Multi-select | Bütçe / Maliyet / Notlar / Mood |
| Bildirim Tercihleri | Multi-select | SLA breach / Stale / Anomaly / Crisis |
| Notlar | Long text | |

Yöneticiler list'i Slack DM workflow'larında kim'e bildirim gideceği için kullanılır.

### LIST #7 — 📐 Brief Şablonları

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Şablon Adı | Text | "Instagram Story 9:16", "Banner 1920x1080" |
| Etiket | Multi-select | Story, Banner, Video, Mailing, Print |
| Hedef Marka | Linked record → Markalar (opsiyonel) | Bazıları markaya özel |
| Boyut | Text | "1920x1080", "1:1", "9:16" |
| Süre Tahmini (saat) | Number | |
| Format | Multi-select | Statik / Video / GIF / Animasyonlu |
| Renk Paleti | Multi-select / Text | Default renkler |
| Hazır Linki | URL | Figma/Canva referans |
| Önizleme | File | Görsel |
| Kullanılma Sayısı | Count → Briefler (Şablon=this) | Auto |
| Son Kullanım | Lookup → Briefler.Created at (max) | Auto |
| Aktif mi? | Checkbox | |

**View'lar:**
- **Gallery** — Önizleme görselleriyle (form için)
- **Sorted by Kullanılma Sayısı** — popüler şablonlar
- **Filtered: Bauhaus** — markaya özel filtreleme

### LIST #8 — 📚 Lessons Learned (Dersler)

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Tarih | Created time | Auto |
| Kim Yazdı | Last modified by | Auto |
| İlgili Brief | Linked record → Briefler | |
| Marka | Lookup → Briefler.Marka | Auto |
| Ders Cümlesi | Text | 1-300 char |
| Etiket | Multi-select | Brief netliği / Format / Revize / Süre / Müşteri / Tool / Workflow |
| Kategori | Status | Pozitif / Negatif / Gözlem |
| Faydalı mı? | Number (reaction count) | Diğerleri 👍 verdi |
| Beğeni Sayısı | Number (auto from reactions) | |
| Doğrulanmış mı? | Checkbox | Yöneticinin onayladığı dersler |

**View'lar:**
- **Filtered: Doğrulanmış** — best practices
- **Sorted by Beğeni** — popüler dersler
- **Filtered: Kategori = Negatif** — hatalardan dersler
- **Search-friendly** — gelecek brief'lerde aranabilir

### LIST #9 — 🚨 Olaylar / Incidents

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Sorun | Text | Required |
| Tarih | Date+Time | Auto |
| Kim Raporladı | Person | Auto |
| Etki Seviyesi | Status | 🟢 Düşük / 🟡 Orta / 🔴 Yüksek / 🚨 Kritik |
| Etki Alanı | Multi-select | Tek iş / Marka / Ekip / Sistem / Müşteri |
| İlgili Brief | Linked record → Briefler | Opsiyonel |
| İlgili Marka | Linked record → Markalar | Opsiyonel |
| Çözüldü mü? | Status | Açık / Çalışılıyor / Çözüldü / Erteleme |
| Çözüm | Long text | |
| Çözen | Person | |
| Çözüm Tarihi | Date | |
| Açık Süre (saat) | Formula | `IF(Çözüm Tarihi, Çözüm - Tarih, NOW - Tarih)` |
| Engelleyici mi? | Checkbox | İş ilerlemesini engelliyor mu |

**View'lar:**
- **Filtered: Açık** — şu an aktif sorunlar
- **Sorted by Etki Seviyesi** — krizler önde
- **Kanban: Çözüldü mü?** — Açık → Çalışılıyor → Çözüldü
- **Filtered: Bu hafta** — son 7 gün

### LIST #10 — 🎨 Tasarım Versiyonları

**Field'lar:** (her brief için iterasyonların ayrı kaydı)
| Field | Tip | Açıklama |
|---|---|---|
| Brief | Linked record → Briefler | Required |
| Marka | Lookup → Briefler.Marka | Auto |
| Versiyon No | Number | 1, 2, 3, ... |
| Yükleyen | Person | |
| Yüklenme Tarihi | Created time | Auto |
| Dosya | File | Required (PNG/JPG/PDF/MP4) |
| Önizleme | File | Otomatik thumbnail |
| Notlar | Long text | "İlk taslak", "Müşteri rev sonrası" |
| Onay Durumu | Status | Beklemede / İç Onay / Müşteri Onayı / Reddedildi |
| AI Brand Compliance Score | Number (0-100) | Claude Vision otomatik analiz |
| AI Notlar | Long text | "Logo doğru ama font Helvetica yerine Roboto" |
| Bu Versiyon Müşteri Geri Bildirimi | Long text | |

**View'lar:**
- **Gallery: tüm versiyonlar** — görsel arşiv
- **Filtered: belirli brief** — bir işin tüm iterasyonları
- **Sorted by Versiyon No** — kronolojik

### LIST #11 — 💬 Müşteri Geri Bildirimleri

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Brief | Linked record → Briefler | |
| Marka | Lookup → Briefler.Marka | Auto |
| Müşteri | Lookup → Briefler.Müşteri | Auto |
| Tarih | Created time | Auto |
| Geri Bildirim Tipi | Status | Onay / Revizyon / Soru / Şikayet / Övgü |
| İçerik | Long text | |
| Hangi Versiyon | Linked record → Tasarım Versiyonları | |
| Yanıtlandı mı? | Checkbox | |
| Yanıtlayan | Person | |
| Yanıt Tarihi | Date+Time | |
| Memnuniyet | Rating (1-5) | Şikayet/övgü için |

### LIST #12 — 📨 Müşteri Email Brief'leri (AI-Powered Inbox)

**En yeni ve devrim niteliğindeki list.** Müşteriden gelen email'ler otomatik AI ile parse edilir, editöre Slack interactive mesaj olarak iletilir, onay/düzeltme/reddet seçenekleri sunulur. Onay sonrası direkt **Briefler list**'ine düşer.

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Email ID | Text | Gmail message ID (unique key) |
| Gönderen Email | Email | Required |
| Gönderen Adı | Text | "Eda from Bauhaus" |
| Konu | Text | Email subject |
| Email Tarih | Date+Time | Created at email |
| Email Body (Tam) | Long text | Orijinal mail metni |
| Email Permalink | URL | Gmail link |
| Email Attachment'lar | File (multi) | PDF/görsel ekler |
| Tespit Edilen Marka | Linked record → Markalar | AI tespit |
| Marka Confidence | Percentage | AI'nın güveni (0-100%) |
| AI Önerilen İş | Long text | Parse edilmiş brief metni |
| AI Önerilen Öncelik | Status | 🔴 Acil / 🟠 Yüksek / 🟡 Normal / 🟢 Düşük |
| AI Önerilen Deadline | Date | Mail'den çıkarılan tarih |
| AI Önerilen Saat | Time | Opsiyonel |
| AI Önerilen Tahmini Süre | Number | Saat |
| AI Önerilen Atanan | Linked record → Tasarımcılar | Smart-suggest |
| AI Önerilen Etiketler | Multi-select | Banner, Story, Mailing, vb. |
| AI Notları | Long text | "Müşteri 3D render istiyor" gibi ek notlar |
| Yönlendirilen Editör | Linked record → Editörler | Marka.Tercih Edilen Editör'den |
| Slack DM URL | URL | Editöre gönderilen interactive mesaj linki |
| Durum | Status | 📨 Geldi / 🤖 AI Parse Ediyor / 👀 Editör İncelemesi / ✏️ Düzeltiliyor / ✅ Brief'e Çevrildi / ❌ Reddedildi / ⚠️ Manuel Müdahale Gerekli |
| Editör Yanıt Süresi (dk) | Formula | `(Editör Karar Verdi - Slack DM) ile dakika` |
| Editör Kararı | Status | Henüz Yok / Onayladı / Düzeltti / Reddetti |
| Editör Düzeltme Notları | Long text | Onaylamadıysa hangi alanları değiştirdi |
| Üretilen Brief | Linked record → Briefler | Onay sonrası oluşan satır |
| AI Doğruluk Skoru | Number (0-100) | Editör onaylarsa 100, düzelttiyse alanlara göre %, reddetti = 0 |
| Reddedilme Sebebi | Multi-select | Spam / Yanlış marka / Brief değil / Eksik bilgi / Tekrar |
| Eğitim Verisi mi? | Checkbox | AI öğrenmesi için saklanan örnek |
| Created at | Created time | Auto |
| Last modified | Last modified | Auto |

**View'lar:**
- **Filtered: Editör İncelemesi** — bekleyen onaylar (editörler için)
- **Kanban: Durum** — 📨 → 🤖 → 👀 → ✅ akışı
- **Filtered: Manuel Müdahale** — AI confidence düşük olan (Cansu için)
- **Filtered: Bu hafta** — son 7 gün email akışı
- **Sorted by Email Tarih DESC** — en yeni mailler
- **Aggregated: Marka × AI Doğruluk** — hangi markada AI ne kadar başarılı

### LIST #13 — 🌡️ Mood Tracker (Ekip Sağlığı)

**Field'lar:**
| Field | Tip | Açıklama |
|---|---|---|
| Tarih | Date | Pazartesi/Cuma |
| Kişi | Person | Required |
| Rol | Lookup → Tasarımcılar.Yetenek veya Editörler.Rol | Auto |
| Mood | Status | 😄 Harika / 😊 İyi / 😐 Normal / 😩 Yorgun / 😞 Kötü |
| Yorum | Long text | Anonim kalabilir |
| Anonim mi? | Checkbox | Default ✓ |
| Hafta | Number | Yıl haftası |

**View'lar:**
- **Filtered: Bu hafta** — yöneticiler haftalık görür
- **Aggregated by Hafta** — trend grafiği
- **Filtered: Yorgun/Kötü** — erken müdahale

---

## 6. WORKFLOW'LAR (Lists Native Trigger'larla)

### WF-1: 📋 Yeni Brief Form (kanal'a pin'lenir)
**Trigger:** "From a link in Slack" (her marka kanalına pin)

**Form alanları:**
- Marka (linked record dropdown — Markalar list'inden)
- İş Açıklaması (text)
- Öncelik (status)
- Deadline (date)
- Saat (opsiyonel time)
- Atanan (person — boş bırakılabilir)
- Tahmini Süre (number, opsiyonel)
- Şablon (linked record, opsiyonel)
- Etiketler (multi-select)

**Submit sonrası adımlar:**
1. Briefler list'ine satır ekle
2. Permalink al → satıra yaz
3. Marka kanalında özet mesaj at
4. Eğer Atanan boşsa → WF-2 (Smart Assign) çalışır
5. Calendar event oluştur (Google Calendar)

### WF-2: 💡 Smart Assign (Brief eklendi, Atanan boş)
**Trigger:** "When item is created" — Briefler list

**Mantık:**
1. Marka linked record'undan o markada en başarılı 3 tasarımcıyı bul
   - Filter: Bu marka'yla yaptığı brief sayısı sıralı
   - Filter: Aktif iş sayısı < 6
   - Filter: İzinde değil (İzin Tarihleri ≠ bugün)
2. Yetenek Seviyesi'ne göre brief önceliği:
   - 🔴 Acil → Senior
   - 🟠 Yüksek → Senior veya Mid
   - 🟡 Normal → Mid veya Junior
   - 🟢 Düşük → Junior tercih
3. En az iş yükü olanı seç
4. Briefler.Atanan field'ını güncelle
5. Threadde "💡 Smart Assign: @X seçildi (geçmişte 8 iş, %92 zamanında, 0.5 ort rev)"

### WF-3: ⚡ Status Change Otomasyonu
**Trigger:** "When field changes" — Briefler.Durum

**Mantık (eski → yeni):**
- 📥 Sırada → 🎨 Tasarımda:
  - İlk Başlama Tarihi otomatik set
  - Slack thread'e timestamp
- 🎨 Tasarımda → 👀 İç Onay:
  - Editör'e DM "Revize hazır, gözden geçirir misin?"
  - Onay Akışı = "Editor Review"
- 👀 İç Onay → 🤝 Müşteri Onayı:
  - Onay Akışı = "Client Review"
  - Eğer marka müşterisi Slack guest ise: müşteriye DM
- 🤝 → ✅ Tamamlandı:
  - Tamamlanma Tarihi set
  - Müşteri Memnuniyeti sor (rating thread'de)
  - Lessons Learned DM
  - Calendar event "complete" işaretle
  - Drive'a final dosya kopyala
- ↩️ Reddedildi/Revize: Rev Sayısı +1, Durum geri 🎨 Tasarımda

### WF-4: ⏰ SLA Eşalonlama (her saat çalışır)
**Trigger:** "On a schedule" — saat başı

**Mantık:** Briefler list filter `Durum = 📥 Sırada`:
- Created at + 4 saat geçti → Atanan'a DM, SLA Durumu = 🟡 4h
- Created at + 8 saat geçti → Atanan + Editör DM, kanal'da küçük not, SLA = 🟠 8h
- Created at + 24 saat geçti → 5 yöneticiye breach DM + #benseno-grafik kanalına `🚨 SLA BREACH 24h+`, SLA = 🔴 24h, Olaylar list'ine ekle

### WF-5: 📅 Deadline Yaklaşıyor (her saat)
**Trigger:** "On a schedule" — saat başı

**Mantık:** Briefler.Deadline yaklaşan ve Durum ≠ ✅:
- Deadline 24h içinde → Atanan'a DM
- Deadline 4h içinde → Atanan + Editör DM
- Deadline geçti → 5 yöneticiye breach + Olaylar list'ine "Geciken iş"

### WF-6: 🎉 Kutlama (Tamamlananlar günlük)
**Trigger:** "When status changes" — Briefler.Durum = ✅

**Mantık:**
- Bu Atanan'ın bugün ✅ sayısı = 3+ → kanal'a tebrik
- 5+ → 5 yöneticiye DM ek tebrik
- İlk ✅ ise → "İlk teslim! 🎯" özel mesaj

### WF-7: 🥶 Stale Brief (Pazartesi 08:00)
**Trigger:** "On a schedule" — Pazartesi 08:00

**Mantık:** Briefler filter `Durum = 📥 Sırada AND Created at < bugün - 7gün`:
- Liste #benseno-grafik kanalına gönder
- Her satır için Olaylar list'ine "Stale brief" ekle (Etki = Orta)

### WF-8: 📊 Saatlik Özet (08:00-17:00)
**Trigger:** "On a schedule" — saat başı (Pzt-Cum 08:00-17:00)

**Mantık:**
- 08:00 → detaylı günlük özet (KPI, deadline, yoğunluk, editör akışı)
- 09:00-17:00 → sadece dikkat çekici durum varsa kısa güncelleme

### WF-9: 📈 Günlük Performans (08:30 hafta içi)
**Trigger:** "On a schedule" — 08:30 Pzt-Cum

**Mantık:** Lists rollup'larından son 7 gün metrikleri çek, kanal'a tablo gönder. Pzt'de WF-7 stale ile birleştir.

### WF-10: 🎉 Haftalık Retrospektif (Cuma 17:00)
**Trigger:** "On a schedule" — Cuma 17:00

**Mantık:**
- Geçen hafta vs bu hafta karşılaştırma
- Kahramanlar (en çok bitiren, en aktif editör, en yoğun marka)
- Anomali tespiti
- Drive'a `haftalik-rapor-{YYYY-MM-DD}-{HHMM}.md` (timestamp'li, çakışma yok)

### WF-11: 📊 Aylık Strateji (ay sonu son iş günü 17:00)
**Trigger:** "On a schedule" — 25-31 17:00, son iş günü kontrolü

**Mantık:**
- Aylık metrikler: toplam brief, toplam saat, toplam gelir, toplam maliyet, kâr marjı
- Top 3 marka/tasarımcı/editör
- Risk göstergeleri
- Drive'a `Aylik-Strateji-{YYYY-MM-DD}-{HHMM}.md`
- 5 yöneticiye DM
- #benseno-grafik kanalına özet

### WF-12: 📚 Lessons Learned Otomasyonu
**Trigger:** "When status changes" — Briefler.Durum = ✅

**Mantık:**
- Atanan + Editöre threadde sor: "Bu işten çıkardığın bir ders var mı? (1 cümle, opsiyonel)"
- Cevap geldiğinde Lessons Learned list'ine satır ekle
- Briefler.Lessons Learned linked record'unu güncelle

### WF-13: 🌡️ Mood Anketi (Pzt sabah, Cuma akşam)
**Trigger:** "On a schedule" — Pzt 09:00 ve Cuma 17:00

**Mantık:**
- Tüm tasarımcı + editörlere DM "Bu hafta nasıl hissediyorsun? 1️⃣😞..5️⃣😄"
- Cevaplar Mood Tracker list'ine eklenir
- Yöneticiler haftalık aggregate görür (gizli sayılar, sadece trend)

### WF-14: 💰 Aylık Faturalama Hatırlatması
**Trigger:** "On a schedule" — ayın 1'i 09:00

**Mantık:** Markalar list'inden geçen ay tamamlanan brief'lerin gelir/maliyet özetini her marka için Drive'a kaydet, Cansu/Görkem'e DM ile fatura hazırlık özeti.

### WF-15: 🎨 AI Brand Compliance Review
**Trigger:** "When item is created" — Tasarım Versiyonları list

**Mantık:**
1. Yüklenen dosyayı Claude Vision'a gönder
2. Marka linked record'undan brand book PDF + renk paleti + font'u referans al
3. AI analiz: logo doğru mu, renkler uygun mu, font uygun mu
4. AI Brand Compliance Score (0-100) yaz
5. Eksik/yanlış varsa AI Notlar field'ına yaz
6. <70 ise tasarımcıya thread'de uyarı

### WF-16: 📐 Şablon Önerisi
**Trigger:** "When item is created" — Briefler list, Şablon boş

**Mantık:**
- Etiket field'ından (Banner, Story vs.) en uygun şablonu Şablonlar list'inden bul
- Threadde öner: "📐 Bu iş için 'Banner 1920x1080' şablonu uygun olabilir → [link]"

### WF-17: 🤖 Brief AI Genişletici
**Trigger:** "When item is created" — Briefler list, İş Açıklaması <50 char

**Mantık:**
- Kısa brief → Claude Haiku ile detaylar üret (boyut, palet, format soruları)
- Threadde göster: "📝 AI Önerileri (onaya tabi): ..."
- Editör onaylarsa Briefler.İş Açıklaması güncelle

### WF-18: 🚨 Anomaly Detection (günlük)
**Trigger:** "On a schedule" — 09:00 Pzt-Cum

**Mantık:** Lists aggregation'larından:
- Bir tasarımcının ortalama revizyonu son 7 gün %50+ arttı → flag
- Bir markada deadline gecikme yığılması → flag
- Bir editörün brief→başlama süresi 2 katına çıktı → flag
- Mood ortalaması düşüyor → flag
- Email-to-Brief AI doğruluk oranı %70 altı → flag (AI eğitim gerekli)
- Olaylar list'ine kayıt + 5 yöneticiye DM

---

## 📨 EMAIL-TO-BRIEF AI WORKFLOW'LARI (Sistemin En Büyük Otomatizasyonu)

### WF-19: 📨 Email Tarama ve AI Parse
**Trigger:** "On a schedule" — her 5 dakika (mesai içi 08:00-18:00 Pzt-Cum)
**Veya (ideal):** Gmail push notification webhook (varsa)

**Adımlar:**

1. **Gmail tarama:** `gorkem@benseno.com.tr` veya özel `tasarim@benseno.com.tr` inbox'unda son 5 dk'da gelen okunmamış mail'leri çek. Filter:
   - Gönderen Markalar.Müşteri Email Domain'lerinden biri (whitelist)
   - VEYA: Subject keyword'ler ("brief", "tasarım", "rica", "iletmek", "sipariş", "design", "creative")
   - Reply chain ise üst mail'in zaten Email Inbox List'inde olup olmadığını kontrol et (duplicate önle)

2. **Email Inbox List'ine kayıt:** Her uygun mail için satır ekle:
   - Email ID (Gmail message_id — unique key)
   - Gönderen, Konu, Tarih, Body, Permalink
   - Durum: 🤖 AI Parse Ediyor

3. **Claude AI Parse** (her email için ayrı çağrı):

```
Sen Benseno reklam ajansının email asistanısın. Aşağıdaki müşteri email'ini analiz et ve tasarım brief'ine dönüştür.

EMAIL:
From: {gönderen}
Subject: {konu}
Date: {tarih}
Body:
---
{body}
---

MARKALAR LIST'I (eşleştirme için):
{Markalar list'inden ad + email domain'leri}

TASARIMCILAR LIST'I (smart-assign için):
{Tasarımcılar list'inden ad + uzmanlık + müsaitlik}

GÖREV:
1. Bu email gerçekten bir tasarım brief'i mi? (yes/no)
2. Hangi markaya ait? (gönderen domain ile eşleştir)
3. Brief metnini netleştir (2-3 cümle)
4. Öncelik ne olmalı? Mail'deki acillik kelimelerine bak (urgent, ASAP, "bugün") 
5. Deadline mail'de geçiyor mu? Geçmiyorsa bu marka için ortalama ne? (default 5 iş günü)
6. Tahmini süre kaç saat? Geçmiş benzer briefler'e bak.
7. Hangi tasarımcı uygun? (uzmanlık + müsaitlik + marka geçmişi)
8. Etiketler ne? (Banner, Story, Mailing, Video, Print, Logo)

Yanıt JSON formatında:
{
  "is_brief": true,
  "marka": "Bauhaus",
  "marka_confidence": 0.95,
  "is_aciklamasi": "30. yıl kampanya banner'ı, 1920x1080, 3D render dahil",
  "oncelik": "🟠 Yüksek",
  "deadline": "2026-05-15",
  "saat": null,
  "tahmini_sure_saat": 4,
  "atanan": "Aykut Arslan",
  "atanan_id": "U06J26R1XCJ",
  "atanan_sebebi": "Bauhaus'ta geçmişte 8 brief yaptı, şu an 1 aktif iş, müsait",
  "etiketler": ["Banner", "Print"],
  "notlar": "Müşteri 3D render istiyor, eski kampanyaya benzer renk paleti",
  "manuel_mudahale_gerekli": false
}

Eğer marka belirsizse: marka_confidence < 0.7 → manuel_mudahale_gerekli = true
Eğer brief değilse (genel bilgi sorusu, vs): is_brief = false
```

4. **Confidence kontrolü:**
   - `marka_confidence ≥ 0.7` ve `is_brief = true` → devam (WF-20)
   - `marka_confidence < 0.7` veya çelişki → Durum: ⚠️ Manuel Müdahale Gerekli, Cansu Kazgan'a (Direktör) DM
   - `is_brief = false` → Durum: ❌ Reddedildi, Reddedilme Sebebi: "Brief değil"

5. **AI önerilerini Email Inbox List'ine yaz:** AI Önerilen ... field'larını doldur.

### WF-20: 👀 Editöre Slack Interactive Mesaj
**Trigger:** "When item is updated" — Email Inbox List, Durum field 🤖 → 👀

**Adımlar:**

1. **Yönlendirilen Editör belirle:**
   - Tespit Edilen Marka.Tercih Edilen Editör'ü oku
   - Yoksa: O markada en aktif editörü bul (Editörler list'inde rollup)
   - Yine yoksa: Cansu Kazgan'a yönlendir (Direktör)

2. **Slack Block Kit interactive DM gönder:**

```json
{
  "channel": "{editör_user_id}",
  "blocks": [
    {
      "type": "header",
      "text": {"type": "plain_text", "text": "📨 Yeni Müşteri Brief'i"}
    },
    {
      "type": "section",
      "fields": [
        {"type": "mrkdwn", "text": "*Marka:*\n🏷️ {Marka} (%{confidence})"},
        {"type": "mrkdwn", "text": "*Gönderen:*\n📧 {gönderen_adı}\n<{gönderen_email}>"},
        {"type": "mrkdwn", "text": "*Konu:*\n{email_konusu}"},
        {"type": "mrkdwn", "text": "*Email Tarih:*\n{tarih}"}
      ]
    },
    {"type": "divider"},
    {
      "type": "section",
      "text": {"type": "mrkdwn", "text": "*🤖 AI Önerisi:*\n\n• *İş:* {iş_açıklaması}\n• *Öncelik:* {öncelik}\n• *Deadline:* {deadline}\n• *Tahmini Süre:* {süre}h\n• *Atanan:* @{atanan}\n• *Sebebi:* {atanan_sebebi}\n• *Etiketler:* {etiketler}\n• *Notlar:* {ai_notları}"}
    },
    {
      "type": "actions",
      "elements": [
        {"type": "button", "text": {"type": "plain_text", "text": "📧 Email'i Aç"}, "url": "{email_permalink}", "style": "default"},
        {"type": "button", "text": {"type": "plain_text", "text": "✅ Onayla"}, "value": "approve_{email_id}", "style": "primary", "action_id": "approve_brief"},
        {"type": "button", "text": {"type": "plain_text", "text": "✏️ Düzelt"}, "value": "edit_{email_id}", "action_id": "edit_brief"},
        {"type": "button", "text": {"type": "plain_text", "text": "❌ Reddet"}, "value": "reject_{email_id}", "style": "danger", "action_id": "reject_brief"}
      ]
    },
    {
      "type": "context",
      "elements": [{"type": "mrkdwn", "text": "💡 24 saat içinde yanıt vermezsen Cansu'ya yönlendirilir"}]
    }
  ]
}
```

3. **Email Inbox List update:**
   - Yönlendirilen Editör = X
   - Slack DM URL = (gönderilen mesaj permalink)
   - Durum: 👀 Editör İncelemesi

4. **Editör'e e-posta CC** (opsiyonel): Slack ulaşmazsa Gmail bildirimi.

### WF-21: ✅ Onay → Brief Oluştur
**Trigger:** Editör "✅ Onayla" butonuna tıkladı (Slack interactive action)

**Adımlar:**

1. **Briefler List'ine yeni satır ekle** (Email Inbox List'inden tüm AI önerilerini kopyala):
   - İş Açıklaması = AI Önerilen İş
   - Marka = Tespit Edilen Marka
   - Öncelik = AI Önerilen Öncelik
   - Atanan = AI Önerilen Atanan
   - Deadline = AI Önerilen Deadline
   - Saat = AI Önerilen Saat
   - Tahmini Süre = AI Önerilen Tahmini Süre
   - Etiketler = AI Önerilen Etiketler
   - Editör = Yönlendirilen Editör (auto)
   - Müşteri Geri Bildirimleri'ne email içeriği eklenebilir
   - Brief Mesaj URL = Email Permalink (orijinal mail referansı)

2. **Email Inbox List update:**
   - Editör Kararı: Onayladı
   - Editör Yanıt Süresi: auto-calculate
   - Üretilen Brief: linked record (yeni Briefler satırı)
   - AI Doğruluk Skoru: 100 (hepsi onaylandı)
   - Durum: ✅ Brief'e Çevrildi
   - Eğitim Verisi mi: ✓ (yüksek doğrulukta örnek)

3. **Marka kanalında özet mesaj:**
   ```
   📨 *Yeni Brief (Email'den)*
   Müşteri: {gönderen}
   İş: {iş}
   Atanan: @{atanan}
   Deadline: {deadline}
   📧 [Email] · 📋 [Brief]
   ```

4. **Atanan tasarımcıya thread'de:**
   - Brand book PDF + ek bilgiler

5. **Diğer Briefler workflow'larını tetikle:** Calendar event, predictive time, vs.

### WF-22: ✏️ Düzelt → Slack Modal
**Trigger:** Editör "✏️ Düzelt" butonuna tıkladı

**Adımlar:**

1. **Slack Modal aç** (Block Kit modal):

```json
{
  "type": "modal",
  "title": {"type": "plain_text", "text": "✏️ Brief Düzelt"},
  "blocks": [
    {"type": "input", "block_id": "is", "label": {"text": "İş Açıklaması"}, "element": {"type": "plain_text_input", "multiline": true, "initial_value": "{ai_oneri}"}},
    {"type": "input", "block_id": "marka", "label": {"text": "Marka"}, "element": {"type": "static_select", "options": [...], "initial_option": {...}}},
    {"type": "input", "block_id": "oncelik", "label": {"text": "Öncelik"}, "element": {...}},
    {"type": "input", "block_id": "deadline", "label": {"text": "Deadline"}, "element": {"type": "datepicker", "initial_date": "{ai_oneri}"}},
    {"type": "input", "block_id": "atanan", "label": {"text": "Atanan"}, "element": {"type": "users_select", "initial_user": "{ai_oneri_id}"}},
    {"type": "input", "block_id": "sure", "label": {"text": "Tahmini Süre (saat)"}, "element": {"type": "number_input"}},
    {"type": "input", "block_id": "etiketler", "label": {"text": "Etiketler"}, "element": {"type": "multi_static_select", "options": [...]}}
  ],
  "submit": {"type": "plain_text", "text": "✅ Brief Oluştur"},
  "close": {"type": "plain_text", "text": "İptal"}
}
```

2. **Submit sonrası:**
   - Briefler List'ine satır ekle (editör'ün düzelttiği değerlerle)
   - Email Inbox List update:
     - Editör Kararı: Düzeltti
     - Editör Düzeltme Notları: Hangi field'ları değiştirdi (auto)
     - AI Doğruluk Skoru: hesapla (örn. 4/7 field aynı kaldı = 57%)
     - Üretilen Brief: linked record
     - Durum: ✅ Brief'e Çevrildi
     - Eğitim Verisi mi: ✓

3. **AI öğrenme verisi:** Hangi field'da AI yanlış bildi → AI prompt'una feedback (manuel düzeltme veya RAG)

### WF-23: ❌ Reddet
**Trigger:** Editör "❌ Reddet" butonuna tıkladı

**Adımlar:**

1. **Modal aç** — sebep sor (single-select):
   - 📧 Spam
   - 🏷️ Yanlış marka
   - 📨 Brief değil (genel bilgi sorusu)
   - ❓ Eksik bilgi (yetersiz)
   - 🔁 Tekrar (zaten gelen brief)

2. **Email Inbox List update:**
   - Editör Kararı: Reddetti
   - Reddedilme Sebebi: seçilen
   - Durum: ❌ Reddedildi
   - AI Doğruluk Skoru: 0
   - Eğitim Verisi mi: ✓ (negatif örnek de değerli)

3. **Eğer "Eksik bilgi" ise:** AI otomatik müşteriye reply taslağı önerir (editöre threadde):
   ```
   Merhaba {gönderen},
   Brief'iniz için aşağıdaki bilgileri rica edebilir miyiz:
   - Hedef boyut (1920x1080? 9:16?)
   - Deadline (kesin tarih)
   - Marka guideline (varsa)
   ...
   ```
   Editör onaylarsa Gmail'den müşteriye reply gönderilir.

### WF-24: ⏰ Editör Yanıt Vermedi (24h SLA)
**Trigger:** "On a schedule" — saat başı

**Mantık:** Email Inbox List'te Durum = 👀 Editör İncelemesi VE Slack DM tarihi 24 saatten eski:
- Cansu Kazgan'a (Direktör) escalate DM
- Email Inbox List'te Yönlendirilen Editör değişir → Cansu
- Original editöre nazik hatırlatma DM

### WF-25: 📊 Email AI Performans Raporu (haftalık)
**Trigger:** "On a schedule" — Cuma 17:00

**Mantık:**
- Geçen hafta gelen email sayısı
- AI doğruluk oranı (Onaylanan / Toplam)
- En çok düzeltilen field
- En çok reddedilme sebebi
- Editör başına ortalama yanıt süresi
- Cansu'ya DM raporu, AI iyileştirme önerileri

---

## 7. BÜYÜK COWORK DASHBOARD'LARI

İki HTML dashboard, Lists API'sinden veri çeker:

### Dashboard 1: 🎨 Pano (`benseno-pano-list`)

**Sekmeler:**
1. **📊 Genel Bakış**
   - 7 KPI kartı (aktif, acil, bugün deadline, geciken, bu hafta tamamlanan, müşteri memnuniyeti, ekip mood)
   - 4 grafik: Tasarımcı yoğunluk, Brand brief dağılımı, Durum dağılımı, Trend
   - Akıllı öneriler (anomali, dengesizlik)

2. **📋 Aktif Briefler**
   - Lists table view embed (filtreli)
   - Click → row detay popup (Slack thread, versiyonlar, geri bildirim)

3. **📅 Gantt + Takvim**
   - 2 haftalık Gantt (Atanan'a göre)
   - Aylık takvim (Deadline'lar)
   - Click → Brief detay

4. **📋 Kanban**
   - 5 sütun: 📥 Sırada / 🎨 Tasarımda / 👀 İç Onay / 🤝 Müşteri Onayı / ✅ Tamam (son 7g)
   - Drag-drop → Lists update API çağrısı

5. **⏰ Yaklaşan Deadline'lar**
   - Timeline view, kritiklik renkli

6. **🎨 Tasarım Galerisi**
   - Tasarım Versiyonları list, gallery view embed

7. **✅ Tamamlananlar**

### Dashboard 2: 📊 Raporlar (`benseno-raporlar-list`)

**Sekmeler:**
1. **📊 Genel Bakış** — KPI, trend, dağılım
2. **👤 Kişi Raporu** — Tasarımcı bazlı
3. **🏷️ Marka Raporu** — Marka kâr-zarar, risk, brand book
4. **👥 Ekip Raporu** — Tasarımcı×Marka heatmap, radar
5. **✍️ Editör Raporu** — Performans, kalite skoru, trend
6. **👤 Tasarımcı Profili** — Dropdown ile detaylı kişisel
7. **🎯 Yönetici** — 5 KPI, anomali, trend, capacity, kalite, marka risk, top performers, slow starters
8. **💰 Finansal** — Aylık gelir, maliyet, kâr marjı, müşteri başına ROI
9. **📚 Lessons Learned** — Aranabilir, etiketli
10. **🚨 Olaylar** — Açık sorunlar, çözülmüşler, trend
11. **🌡️ Mood** — Ekip sağlığı (yöneticiler için)
12. **📜 İş Geçmişi** — Tüm activity log

**Ortak özellikler:**
- Lists API'den canlı veri çekme (slack_list_items, slack_get_list_item)
- Mobile responsive
- PDF export
- localStorage tab/filter persistence
- Real-time refresh (workflow trigger ile invalidate)

**Drive'a yüklenir:**
- Her 30 dk timestamped HTML üretilir (`dashboard-pano-{YYYY-MM-DD}-{HHMM}.html`)
- Slack Canvas'a (kullanım kılavuzu) "Canlı Linkler" güncellenir

---

## 8. KULLANICI DENEYIMI ÖRNEKLERİ

### Senaryo 1: Editör Brief Yazıyor
1. Eda Tireli #marka-bauhaus kanalına gelir
2. Pin'lenmiş **"📋 Yeni Brief"** linkine tıklar (WF-1)
3. Açılan formu doldurur:
   - Marka: Bauhaus (otomatik bu kanal'dan)
   - İş: "30. Yıl kampanya banner'ı"
   - Öncelik: 🔴 Acil
   - Deadline: 5 Mayıs
   - Saat: 14:00
   - Atanan: (boş bırakır)
   - Şablon: Banner 1920x1080
   - Etiketler: Banner, Print
4. Submit → Briefler list'ine satır eklenir
5. WF-2 Smart Assign çalışır: "Bu markada Aykut en başarılı, müsait ve Senior" → Atanan = Aykut
6. WF-15 Şablon kullanıldığı için boyut, palet, font önerileri otomatik fill
7. Slack thread'de Aykut'a notification + brand book PDF
8. WF-17 İş Açıklaması kısaysa AI genişletici öneri

### Senaryo 2: Tasarımcı Çalışıyor
1. Aykut Slack'i açar, "Bana atanan" view'una bakar
2. "30. Yıl kampanya banner'ı" satırına tıklar
3. Durum'u 🎨 Tasarımda'ya çeker (dropdown)
4. WF-3 tetiklenir: İlk Başlama Tarihi auto-set, Slack thread'e timestamp
5. Aykut tasarımı yapar, Tasarım Versiyonları list'ine v1 yükler
6. WF-15 AI Brand Compliance score 87 verir, "Logo doğru, fontlar uygun"
7. Aykut Durum'u 👀 İç Onay'a çeker
8. WF-3 Eda Tireli'ye DM "Revize hazır"

### Senaryo 3: Müşteri Onayı
1. Eda Tireli inceler, 🤝 Müşteri Onayı yapar
2. Müşteri (Bauhaus) Slack guest ise → DM gönderilir
3. Müşteri Tasarım Versiyonları gallery view'unda görür
4. Müşteri Geri Bildirimleri list'ine yorumunu yazar
5. Onay → Briefler.Durum = ✅
6. WF-3 Tamamlanma flow başlar
7. WF-12 Lessons Learned: "Bauhaus için 3D render ekleyince müşteri çok memnun oldu"

### Senaryo 4: 📨 Müşteriden Email Geldi (AI-Powered Brief)
1. Bauhaus müşterisi `eda@bauhaus.com.tr` saat 09:15'te şu mail'i atar:
   ```
   Konu: 30. yıl kampanya banner ricası
   Body:
   "Merhaba, Bauhaus 30. yıl kampanyamız için sosyal medyaya banner tasarımı yaptırmak istiyoruz. 1920x1080 boyutunda, eski kampanyamıza benzer kırmızı-beyaz palette, 3D render dahil olabilir. 15 Mayıs'a kadar elimizde olmalı, biraz acelemiz var. Teşekkürler."
   ```
2. **WF-19** 5 dk içinde mail'i tarar, Email Inbox List'e ekler
3. Claude AI parse eder:
   - Marka: Bauhaus (95% confidence — `@bauhaus.com.tr` domain)
   - İş: "30. yıl kampanya banner — 1920x1080, kırmızı-beyaz palette, 3D render"
   - Öncelik: 🟠 Yüksek ("biraz acelemiz var" tespit)
   - Deadline: 15 Mayıs
   - Tahmini Süre: 4 saat (geçmiş benzer Bauhaus banner'larına bakar)
   - Atanan: Aykut Arslan (Bauhaus'ta 8 başarılı iş, 1 aktif)
   - Etiketler: Banner, Print
4. **WF-20** Eda Tireli'ye (Bauhaus editörü) Slack interactive DM gönderir
5. Eda DM'i 5 dk sonra açar, AI önerisini görür
6. Tahmini süre 4 → 5 saat değiştirmek istiyor → "✏️ Düzelt" tıklar
7. **WF-22** Modal açar, Eda sadece tahmini süreyi 5'e çeker, submit
8. Briefler List'ine yeni satır eklenir, Aykut'a notification gider
9. Email Inbox List: Durum=✅ Brief'e Çevrildi, AI Doğruluk Skoru=85% (1/7 field düzeltildi)
10. AI öğrenir: "Bauhaus banner tahmini için ortalamayı 4 → 4.5'e çek"

### Senaryo 5: Yönetici (Cansu) Sabah Bakar
1. Cansu Cowork'te Raporlar Dashboard açar → 🎯 Yönetici sekmesi
2. Görür:
   - 12 aktif brief, 2 acil, 1 SLA breach
   - Eda Tireli son 7 günde +%40 brief artışı (anomaly flag)
   - Bauhaus markası %38 kâr marjı (sağlıklı)
   - JNJ markası %12 (yoğun revizyon) — risk flag
   - 3 stale brief (Pzt sabah listesi)
3. Olaylar list'ine bakıp açık sorunlara müdahale eder

---

## 9. PERMISSIONS & GİZLİLİK

### List-level erişim
| List | Tasarımcılar | Editörler | Yöneticiler | Müşteri (guest) |
|---|---|---|---|---|
| Briefler | Read+Write (sadece kendi atanmış olanlar) | Full | Full | Read (sadece kendi markaları) |
| Markalar | Read | Read | Full | Read (sadece kendi markası) |
| Müşteriler | Hidden | Read | Full | Read (kendisi) |
| Tasarımcılar | Read (Saatlik Ücret hariç) | Read (Saatlik Ücret hariç) | Full | Hidden |
| Editörler | Read | Read | Full | Hidden |
| Yöneticiler | Read | Read | Read | Hidden |
| Şablonlar | Read+kullan | Full | Full | Hidden |
| Lessons Learned | Read+yaz | Read+yaz | Full | Hidden |
| Olaylar | Read+yaz (kendi raporladığı) | Read+yaz | Full | Hidden |
| Tasarım Versiyonları | Full (kendi tasarımları) | Read | Full | Read (kendi markaları) |
| Müşteri Geri Bildirimleri | Read | Full | Full | Write (kendi yorumu) |
| Mood Tracker | Write (kendi mood'u) | Write | Read aggregate | Hidden |

### Field-level gizlilik
- **Saatlik Ücret** (Tasarımcılar) — sadece Yöneticiler
- **Maliyet, Kâr, Kâr Marjı** (Briefler) — sadece Yöneticiler
- **Aylık Bütçe, Kâr Marjı** (Markalar) — sadece Yöneticiler
- **Notlar** (gizli notlar) — sadece Yöneticiler
- **Mood, Yorum** (Mood Tracker) — anonim aggregation

---

## 10. SLACK CANVAS — KULLANIM KILAVUZU OLARAK

Tek bir Canvas oluştur, sistem rehberi olur:

```
# 🎨 Benseno Tasarım — Sistem Rehberi

## 🚀 Hızlı Erişim
- 📋 [Briefler List](slack-list-link)
- 🏷️ [Markalar](slack-list-link)
- 📐 [Şablonlar](slack-list-link)
- 📚 [Dersler](slack-list-link)
- 🚨 [Olaylar](slack-list-link)
- 📊 [Pano Dashboard](drive-link)
- 📈 [Raporlar Dashboard](drive-link)

## 📋 Brief Yazma (Editörler için)
1. İlgili marka kanalında pin'li **"📋 Yeni Brief"** linkine tıkla
2. Form doldur: marka, iş, öncelik, deadline, atanan (opsiyonel)
3. Submit → otomatik Briefler list'ine düşer
4. Atanan boşsa sistem en uygun tasarımcıyı önerir

## 🎨 İş Yapma (Tasarımcılar için)
1. Kendi "Bana atanan" view'una bak (Pano dashboard veya Slack list)
2. İşe başlayınca Durum field'ını **🎨 Tasarımda**'ya çek
3. Tasarımı bitirip Tasarım Versiyonları list'ine yükle
4. **👀 İç Onay**'a geç → editör revize eder
5. Editör onaylar → **🤝 Müşteri Onayı**
6. Müşteri onayı → **✅ Tamamlandı**
7. (Opsiyonel) Lessons Learned tek cümle yaz

## 📐 Şablon Kullanma
Brief açılırken Şablon dropdown'undan seç → boyut, palet, font otomatik dolar.

## 🚨 Sorun Bildirme
Olaylar list'ine yeni satır → Etki seviyesi seç → çözüm sürecinde güncel tut.

## ⏰ SLA Kuralları
- 4 saatte ⏳ Sırada → tasarımcıya hatırlatma
- 8 saatte → editör + tasarımcı
- 24 saatte → yöneticilere breach
- 24h+ ise sistem otomatik Olaylar list'ine kayıt

## 🌡️ Mood
Pzt sabah ve Cuma akşam DM gelir, 1-5 yıldız ile mood değerlendir. Anonim olabilir.

## 📚 Lessons Learned
✅ sonrası DM gelir: "Bu işten ders var mı?" → tek cümle yaz, Lessons Learned list'inde kalır.

## 💡 Smart Assign
Brief atanmadan açılırsa sistem marka geçmişine, yetenek seviyesine, izin durumuna ve yoğunluğa göre en uygun tasarımcıyı önerir.

## 🎯 Yönetici Erişimi
5 yönetici (Görkem, Reyhan, Cansu, erdem, İpek) Raporlar dashboard'unda 🎯 Yönetici sekmesinde tüm sistemi görür.

## ❓ `durumm` Komutu
#benseno-grafik kanalında `durumm` yaz → bot DM ile bu rehberi gönderir.
```

Bu Canvas Slack workflow'larıyla otomatik güncel tutulur.

---

## 11. SCHEDULED TASKS (Cowork tarafından)

| Task | Cron | Görev |
|---|---|---|
| `benseno-list-helper` | `*/30 8-17 * * 1-5` | Lists workflow'larını destekleyici işler: Drive HTML üretimi, Calendar event create, AI brief expansion, brand compliance review tetiklemesi |
| `benseno-mood-pazartesi` | `0 9 * * 1` | Mood anketi DM gönder |
| `benseno-mood-cuma` | `0 17 * * 5` | Mood anketi DM gönder |
| `benseno-anomaly-detect` | `0 9 * * 1-5` | Lists aggregation'larından anomali tespit, Olaylar list'ine kayıt |
| `benseno-aylik-faturalama` | `0 9 1 * *` | Ay başında geçen ay özet, müşteri başına faturalama hazırlık |

> 💡 Not: Çoğu polling task'ı yok — Lists workflow trigger'ları gerçek zamanlı yapıyor. Sadece yukarıdaki minimal scheduled task'lar gerekli.

---

## 12. OPSİYONEL: MÜŞTERİ PORTALI

İleri seviye özellik:
- Her marka için public bir Drive HTML: `dashboard-{marka}-{tarih}.html`
- Müşteri filter'lı tablo görür: kendi markasının briefler'i, durum, deadline
- Tasarım Versiyonları gallery view embed
- Müşteri Geri Bildirimleri form (yeni yorum yazabilir)
- Memnuniyet rating

Drive linki müşteri ile paylaşılır (Slack guest gerekmez).

---

## 13. AI ENTEGRASYONLARI (Lists workflow'larıyla)

| AI özelliği | Trigger | Çıktı |
|---|---|---|
| **Brief AI Genişletici** | Briefler.İş Açıklaması <50 char | Threadde detaylar (boyut, palet, format) |
| **AI Brand Compliance** | Tasarım Versiyonları yeni dosya | Score + Notlar field'larına yazılır |
| **Predictive Time** | Briefler yeni satır | Tahmini Süre fill (geçmişten benzer iş) |
| **Anomaly Auto-Investigation** | Anomaly tespit edildi (WF-18) | Claude araştırma threadde + öneri DM |
| **Smart Assign Reasoning** | WF-2 çalıştığında | Threadde "Neden bu kişi seçildi" açıklaması |
| **Weekly Retrospective** | WF-10 (Cuma 17:00) | Claude analiz raporu Drive'a markdown |
| **Monthly Strategy** | WF-11 (ay sonu) | Claude stratejik özet PDF |
| **Brief Quality Check** | Briefler create | Eksik bilgi varsa thread'de uyarı + öneri |
| **📨 Email-to-Brief Parser** | WF-19 (her 5 dk Gmail check) | Müşteri mail'lerini brief'e dönüştürür, editöre Slack interactive DM |
| **📧 Müşteri Reply Taslağı** | WF-23 (eksik bilgi reddi) | Eksik bilgi sorma mail'i AI üretir, editör onaylayınca gönderilir |
| **🎯 Smart Marka Eşleştirme** | WF-19 içinde | Email gönderen domain → Markalar.Email Domain'leri lookup |
| **📚 AI Eğitim Verisi Toplama** | Her email kararı sonrası | Onaylanan/düzeltilen/reddedilen tüm email'ler eğitim verisi olarak Email Inbox List'te kalır |

---

## 14. MIGRATION VE ROLLOUT (Sıfırdan)

### Faz 1 — Foundation (Gün 1-2)
- [ ] MCP'nin Slack Lists tool desteğini test et (`slack_create_list`, `slack_add_list_item`, vs.)
- [ ] Yoksa: Slack Web API endpoint'lerini test et (`HTTP fetch` ile)
- [ ] **AskUserQuestion** ile kritik kararlar:
  - List'leri hangi sırayla kuralım? (önerim: Markalar + Müşteriler → Tasarımcılar + Editörler → Şablonlar → Briefler → diğerleri)
  - Şu anda elinizde olan brand book PDF'leri var mı? (Markalar list'ine upload için)
  - Saatlik ücret ve müşteri sözleşme bilgileri Cowork'e verilebilir mi yoksa sen elle gireceksin mi?
  - Müşteri Slack guest erişimi açacak mısın yoksa sadece Drive linki yeterli mi?
  - Mood tracker ne kadar zorunlu (anonim default vs gönüllü)?

### Faz 2 — Core Lists (Gün 3-5)
- [ ] **Markalar** list'i (19 satır) — Marka kanalları + müşteri linkleri
- [ ] **Müşteriler** list'i (Markaların müşterilerini ayrı list'te tut)
- [ ] **Tasarımcılar** list'i (7 satır)
- [ ] **Editörler** list'i (8 satır)
- [ ] **Yöneticiler** list'i (5 satır)
- [ ] **Şablonlar** list'i (boş başla, kullanıcı doldursun)

### Faz 3 — İş Akışı (Gün 6-9)
- [ ] **Briefler** list'i (linked records'larla)
- [ ] **Tasarım Versiyonları** list'i
- [ ] **Müşteri Geri Bildirimleri** list'i
- [ ] **Lessons Learned** list'i
- [ ] **Olaylar** list'i
- [ ] **Mood Tracker** list'i

### Faz 4 — Workflow'lar (Gün 10-12)
- [ ] WF-1 (Yeni Brief Form) — her marka kanalı için pin
- [ ] WF-2 (Smart Assign)
- [ ] WF-3 (Status Change)
- [ ] WF-4 (SLA Eşalonlama)
- [ ] WF-5 (Deadline Yaklaşıyor)
- [ ] WF-6 (Kutlama)
- [ ] WF-7 (Stale)
- [ ] WF-8, 9, 10, 11 (Saatlik / Günlük / Haftalık / Aylık raporlar)
- [ ] WF-12 (Lessons Learned)
- [ ] WF-13 (Mood)
- [ ] WF-14 (Faturalama)
- [ ] WF-15, 16, 17, 18 (AI entegrasyonları)

### Faz 5 — 📨 Email-to-Brief AI Pipeline (Gün 13-15)
**KRİTİK FAZ — Sistemin en güçlü farklılaştırıcı özelliği**

- [ ] **Gmail MCP integrasyonu** test (Gmail messages read access var mı?)
- [ ] Yoksa: Google Workspace Admin'den Gmail API access izni
- [ ] **Email Inbox List** (LIST #12) kur
- [ ] **Markalar List**'e Email Domain field'ları ekle:
  - Her marka için müşteri email domain'leri gir (örn. Bauhaus → @bauhaus.com.tr, @bauhausgrubu.com)
  - Whitelist email kişileri (müşteri kontakları)
  - Otomatik Email Brief Aktif checkbox'ı ✓
  - Confidence eşiğini 70% set
- [ ] **WF-19** (Email Tarama ve AI Parse) yayınla
  - Cron: `*/5 8-18 * * 1-5` (her 5 dk mesai içi)
  - Test edilecek edge case'ler: reply chain, attachment'lı mail, çoklu marka mention
- [ ] **WF-20** (Editöre Interactive Slack DM) yayınla
  - Block Kit interactive button'lar test
  - Editör mention'ı doğru çalışıyor mu
- [ ] **WF-21** (Onay → Brief Oluştur) yayınla
  - Briefler list'ine doğru field mapping
  - Marka kanalında özet mesaj test
- [ ] **WF-22** (Düzelt → Modal) yayınla
  - Slack modal block kit
  - Field değişiklikleri doğru kaydediliyor mu
- [ ] **WF-23** (Reddet) yayınla
  - Sebep dropdown
  - "Eksik bilgi" için AI reply taslağı
- [ ] **WF-24** (24h SLA Editör) yayınla
- [ ] **WF-25** (Haftalık Email AI Performans Raporu) yayınla
- [ ] **Pilot test:** 1 hafta tek marka (örn. Bauhaus)
  - Sahte email gönder (kendi mail adresinden)
  - AI parse doğruluğu ölç
  - Editör (Eda Tireli) deneyimini izle
- [ ] **AI prompt iyileştirme:** Pilot sonrası gerçek veri ile prompt fine-tune
- [ ] **Tüm markalara aç** (rollout)

### Faz 6 — Dashboard'lar + Canvas Kılavuzu (Gün 16-17)
- [ ] Cowork artifact: Pano (12 sekme)
- [ ] Cowork artifact: Raporlar (12 sekme)
- [ ] Slack Canvas oluştur: Sistem Rehberi
- [ ] `durumm` keyword workflow oluştur (kanal'a pin)
- [ ] 5 scheduled task oluştur

### Faz 6 — Test ve Yayın (Gün 15)
- [ ] **Pilot test:** 1 marka (Bauhaus) için 3 gerçek brief
- [ ] **Tasarımcı eğitimi:** 30 dk Slack toplantı, ekran paylaşımıyla yeni akış
- [ ] **Editör eğitimi:** 30 dk, brief form'unu kullanma
- [ ] **Yönetici eğitimi:** 15 dk, dashboard'da neyi nerede bulurum
- [ ] **Tüm markalar canlıya** (rollout)
- [ ] İlk hafta her gün durum kontrolü

---

## 15. ÖNEMLI TEKNIK NOTLAR

### MCP Lists Desteği
- **İlk olarak test et:** Hangi Slack Lists tool'ları mevcut? Genelde `slack_create_list`, `slack_add_list_item`, `slack_update_list_item`, `slack_delete_list_item`, `slack_read_list`, `slack_list_items` beklenir
- **Yoksa fallback:** Slack Web API direkt fetch (HTTPS endpoint'leri)
- **Workflow Builder UI** ile mi kuracağız yoksa programmatic mi? — İdeal: programmatic ki tekrar üretilebilir olsun

### Linked Records Stratejisi
- Briefler list'i merkezi olur, diğer 11 list'le linked
- Linked records yerine ID-string saklamayı dene (basit fallback)

### Permission'lar
- Slack Lists permissions field-level değil, list-level olabilir → workaround: gizli field'ları ayrı list'te tut (örn. **Tasarımcı_Mali** list'i sadece yöneticilere açık)

### Form Kurulumu
- Slack Workflow Builder Form trigger ile birleştir
- "From a link in Slack" + Form steps kombinasyonu

### Dashboard Lists API Çağrıları
- Cowork artifact içinden `window.cowork.callMcpTool('slack_list_items', {list_id})` ile çekilir
- Cache'lemek için localStorage + 30 sn TTL

### Müşteri Slack Guest
- Multi-channel guest plan'ında kalır (sadece kendi marka kanalını görür)
- VEYA: müşteri yerine Drive paylaşım linki tercih edilebilir (daha basit)

---

## 16. BAŞARI METRİKLERİ (3 ay sonra)

| Metrik | Hedef | Şu an (henüz veri yok) |
|---|---|---|
| Brief'ten başlamaya ortalama süre | <8 saat | — |
| Zamanında teslim oranı | >85% | — |
| Ortalama revizyon sayısı | <1.5 | — |
| Müşteri memnuniyet ortalaması | >4.2/5 | — |
| SLA breach (24h+) ayda | <3 | — |
| Tasarımcı ortalama mood (haftalık) | >3.8/5 | — |
| Editör kalite skoru | >75/100 | — |
| Marka kâr marjı (ortalama) | >25% | — |
| Manuel veri girişi süresi | <5 dk/brief | — |
| Sistem stabilitesi | %99 uptime | — |
| **📨 Email AI doğruluk oranı** | **>80% (onay-direkt)** | **— (henüz canlı değil)** |
| **📨 Email-to-brief otomasyonu** | **>%70 (manuel yazılan vs gelen)** | **—** |
| **📨 Editör email yanıt süresi** | **<2 saat ortalama** | **—** |
| **📨 Yanlış marka tespit oranı** | **<5%** | **—** |

---

## 17. İLK ADIMLAR (Cowork session'ı için)

Bu prompt'u aldıktan sonra Cowork şunları yapsın:

1. **MCP Lists tool'larını listele** — mevcut tool'ları araştır, yoksa Slack Web API alternatifini test et
2. **Slack ortamını doğrula** — kanalların erişimini, ekibin doğruluğunu kontrol et
3. **Drive klasörü erişimini doğrula** — `14gz...` ID'sine read/write var mı
4. **AskUserQuestion ile kullanıcıya** (Görkem'e) 7 kritik soru sor:
   - "Şu anda elinde Saatlik Ücret bilgileri var mı yoksa sonra elle mi girersin?"
   - "Müşteri sözleşme bilgileri (Aylık Bütçe, Sözleşme Bitiş) ile başlayalım mı yoksa minimum'la mı?"
   - "Brand book PDF'leri Drive'da mevcut mu, link verebilir misin? Yoksa sonradan upload mı?"
   - "Müşteri Slack guest erişimi açmayı düşünüyor musun veya sadece Drive linki yeterli mi?"
   - "Pilot olarak hangi marka ile başlayalım — Bauhaus mu, başka mı?"
   - **"📨 Email-to-Brief AI hangi mail adresinden tarayacak — `gorkem@benseno.com.tr` mi yoksa özel `tasarim@benseno.com.tr` veya `briefs@benseno.com.tr` açacak mısın?"**
   - **"📨 19 markanın müşteri email domain'lerini biliyor musun (her marka için en az 1 ana domain — Bauhaus → @bauhaus.com.tr gibi)? Hepsini şimdi vereceksin yoksa Markalar list'i kurulduktan sonra elle mi gireceksin?"**
5. **TaskCreate ile 6 fazın task'larını oluştur** (~50 task toplam)
6. **Faz 1'e başla** — MCP testi ve foundation kurulumu

---

## SON NOTLAR

- Bu sistem **Lists-native** olarak tasarlandı — markdown parse veya polling yok
- **13 list + 25 workflow + 5 minimal scheduled task** = stabil mimari
- Müşteri tarafı opsiyonel ama hazır
- Finansal katman dahil (kâr-zarar görünürlüğü)
- AI entegrasyonları workflow trigger'larla bağlı
- Mobile-first tasarım
- Field-level permissions ile gizlilik korunur
- **📨 Email-to-Brief AI:** Müşteri mail'ini AI ile otomatik brief'e çevirip editöre Slack interactive mesajla sunan, sistemi yarı-otomatik yapan kritik özellik

### 🎯 Email-to-Brief Pipeline Özet

Müşteri mail'i → 5 dk içinde AI parse → editöre Slack DM (3 buton: ✅/✏️/❌) → onay sonrası Briefler list'inde brief oluşur → tasarımcı çalışmaya başlar. Editör yazma yükü %50+ azalır, manuel hata bitir, müşteri yanıt süresi 1 saat altına iner.

**Hedef:** Manuel iş %80 azalsın, real-time görünürlük artsın, müşteri memnuniyet yükselsin, **email→brief süresi <1 saat** olsun.

İyi çalışmalar 🚀
