# H2. SESSİZ SERVİS — Geliştirici Senaryo Dosyası (2/2): Bölüm 11–20, Final ve Ekler

> H1'in devamıdır. Kimlik şeması, sistemler ve kart formatı H1 §0'daki gibidir.
> Diyalog metni: **C3, C4, F.** Burada kaynak + anahtar replikler verilir.

---

# BÖLÜM 11 — "ELEKTRİK PANOSU"

### SCN_11_01 — Hazırlık
- **Mekân:** ENV_ODA212_Y1, ENV_YEMEKHANE_Y1 · 6 Aralık · B
- **Karakter:** Kael, Hatice
- **Akış:** Çelişki Panosu: 10 m + Elektrik Panosu + K2. Hatice: *"Pazartesiye bir saat var."*
- **Diyalog:** C3 §11.1.

### SCN_11_02 — Sessiz Melodi · PZL_08 (H8)
- **Mekân:** ENV_ARSIV_KORIDOR_Y0 (A: temizlik dolabı) / Y1 (B: pano kapısı) · 02.10 · **A + B**
- **Akış:** A kilidin 5 tonunu duyar; B dört renkli düğmeyle Hat'a dinletir; çözüm **sarı–sarı–mavi–yeşil–sarı.** Kapı iki zamanda açılır.
- **Diyalog:** F §H8.
- **Etkileşim:** A: Dinle + gizlenme; B: tuş takımı.
- **Ödül:** `F_PANO_ACIK`.
- **Varlık:** PRP_TUSTAKIM_4RENK (ton/şekil/renk), PRP_TEMIZLIK_DOLABI.
- **Ses/Görsel:** SFX_KILIT_MELODI (5 ton, 4 pitch), görsel ritim alternatifi (erişilebilirlik).

### SCN_11_03 — K2 (Laboratuvar)
- **Mekân:** ENV_K2_Y1 · B
- **Karakter:** Kael, Barış (gizlenme), 3 uyuyan hasta (R., B., M.)
- **Akış:** Gözlem koğuşu (5 yatak, 3 dolu), kayıt odası, soğutucu (SK-9), "Ş—" dolabı, Barış'ın monologu; günlükte **Kael'in adı.**
- **Diyalog:** C3 §11.3. *"Lütfen bu kez kimse tepki vermesin."*
- **Görev:** QST_11_01 (B) "K2'yi keşfet."
- **Varlık:** ENV_K2_Y1 (4 bölüm), CHR_BARIS, 3× CHR_HASTA_UYKU, DOC_BARIS_GUNLUK, PRP_SOGUTUCU_SK9, PRP_DOLAP_S.
- **Ses/Görsel:** Soğuk beyaz ışık; monitör bip; **şiddet/acı yok.**

---

# BÖLÜM 12 — "SS-0417"

### SCN_12_01 — Kayıt Odası
- **Mekân:** ENV_K2_KAYIT · 7 Aralık · B
- **Akış:** SS-0417 dosyası: seçim formu, uygulama çizelgesi, gözlem günlüğü, son aşama, **"H.E."**; telefonla fotoğraf.
- **Diyalog:** Kael içsesi: *"Arayan 'K.'… Benim."*
- **Varlık:** DOC_SS0417 (5 sayfa), UI_KAMERA_B.

### SCN_12_02 — Mine ve Defne
- **Varlık:** DOC_SS0231, DOC_SS0303, DOC_MEZARLIK_KAYIT (K-14…K-17).

### SCN_12_03 — Eksik Sayfa · PZL_09
- **Mekân:** K2 + Defter (A)
- **Akış:** 7 sayfayı A'nın tarifiyle sıralama; 12–13 Aralık boş.
- **Ödül:** `F_EKSIK_GUN`.

### SCN_12_04 — Barış ile Yüzleşme
- **Karakter:** Kael, Barış
- **Diyalog:** C3 §12.4. *"Şafak diye. Ama ben sana söylemedim."*

### SCN_12_05 — H9: "İlaçlarını İç"
- **Diyalog:** F §H9.
- **Etkileşim:** B 3 deneme; "Söylemeye Çalış" ile kum sesi.

---

# BÖLÜM 13 — "SAKSI"

### SCN_13_01 — Boş Saksı
- **Mekân:** ENV_ODA212_Y1 · 8 Aralık · B
- **Varlık:** DOC_NOT_NDEMIRTAS ("Odanız temizlenmiştir").

### SCN_13_02 — Sahne Arkası
- **Mekân:** ses · **sadece ses** (Nuray–Haluk)
- **Diyalog:** C3 §13.2. *"Düzeni korumak bir duygu meselesi değildir."*

### SCN_13_03 — Mavi Etiket (tepsi)
- **Mekân:** ENV_MUTFAK_Y1
- **Diyalog:** C3 §13.3. *"Bu tepsi benden çıkmadı."*
- **Varlık:** PRP_TEPSI_MAVI.

### SCN_13_04 — İlk Belirtiler
- **Akış:** 21.00 uyku; 01.45 uyanış.
- **Sistem:** Belirti kademesi 1–2 (C3 §0.4).

### SCN_13_05 — H10: Belirtiler
- **Diyalog:** F §H10. Veyra'nın mavi etiket hatırası.

---

# BÖLÜM 14 — "BUNDAN EMİN MİSİN?"

### SCN_14_01 — Başhekim'in Odası
- **Mekân:** ENV_BASHEKIM_Y1 · 10 Aralık · B
- **Diyalog:** C3 §14.1. *"Elinizde telefon yoktu, Kael Bey."*
- **Etkileşim:** [Direnmek][İtiraf etmek][Karşı saldırı]; gerçeklik halkası.
- **Varlık:** PRP_KAYIT_CIHAZI (yeşil ışık).

### SCN_14_02 — Hafıza Boşluğu
- **Akış:** Kael kendini koridor bankında bulur; Defter otomatik satır.
- **Sistem:** Atlama (20 dk), ses filtresi.

### SCN_14_03 — Aysel
- **Diyalog:** C3 §14.3. *"Ben bilmemek için bir yıldır savaşıyorum."*
- **Ödül:** PRP_ANAHTAR_216.

### SCN_14_04 — H11
- **Diyalog:** F §H11. *"O zaman birlikte buluruz."*

---

# BÖLÜM 15 — "ŞAFAK"

### SCN_15_01 — Mutfak Defteri · PZL_10 (Mavi Etiket)
- **Mekân:** ENV_MUTFAK_Y0 (A) / Y1 (B) · **A + B**
- **Akış:** A efsane kâğıdını görür; B defterdeki renkleri çözer.
- **Çözüm:** Mavi = SS; tepsi imzası "N.D. — onay: H.E."
- **Varlık:** DOC_MUTFAK_DEFTER, DOC_EFSANE_KAGIDI.

### SCN_15_02 — Oda 216
- **Mekân:** ENV_ODA216_Y1
- **Akış:** Defne'nin köprüsü ve notu: *"Köprü hâlâ duruyor."*
- **Varlık:** PRP_KOPRU_NOT.

### SCN_15_03 — "Ş—" Dolabı
- **Mekân:** ENV_K2_Y1
- **Akış:** SS-0534 (Kael); Şafak: 4 ampul, 72 saat; Kael hesap yapar.
- **Varlık:** DOC_SS0534, PRP_ETIKET_SAFAK.

### SCN_15_04 — H12
- **Diyalog:** F §H12. Mandal isteği.

---

# BÖLÜM 16 — "N.D."

### SCN_16_01 — H12'nin Son On Dakikası
- **Akış:** Mandal isteği.

### SCN_16_02 — Mandal · PZL_11
- **Mekân:** ENV_TERAPI_BALKON_Y0 (A) / Y1 (B) · 12 Aralık · **A + B**
- **Akış:** A, Ece dışarıdayken vidayı gevşetir (90 sn); B Ece ile konuşur; pencere aralanır.
- **Ödül:** `F_MANDAL_GEVSEK`.
- **Varlık:** PRP_MANDAL_VIDA, PRP_BOZUK_PARA.

### SCN_16_03 — Ece'nin Gerçeği
- **Diyalog:** C4 §16.3. *"Okuyan çıksın diye."*

### SCN_16_04 — Balkondan Nuray'ın Odasına
- **Mekân:** ENV_NURAY_ODA_Y1
- **Akış:** Çekmeceler; "Hocam" defteri; yapışkan not; anahtarlık.
- **Varlık:** DOC_HOCAM_DEFTERI, DOC_POSTIT_SUCLAMAK, PRP_ANAHTARLIK_NURAY.

### SCN_16_05 — Karşılaşma
- **Diyalog:** C4 §16.5. *"O notu ben yazdım."*

### SCN_16_06 — K2'ye Koşu (Kovalamaca)
- **Mekân:** koridorlar, K2 kapısı
- **Etkileşim:** Kısayollar (216 anahtarı); kapıları kilitleyerek yönlendirme.
- **Karakter:** Nuray, Kael, Aysel, Rıfat, Barış
- **Diyalog:** C4 §16.6. *"Yeter."*

---

# BÖLÜM 17 — "HOCAM"

### SCN_17_01 — Cemal Bey
- **Mekân:** ENV_MUDUR_ODA_Y1
- **Diyalog:** C4 §17.1. *"Bu, masum olmak da değil."*
- **Ödül:** PRP_YEDEK_ANAHTAR_BASHEKIM.

### SCN_17_02 — Veyra ve Başhekim (A)
- **Mekân:** ENV_BASHEKIM_Y0 · 12 Aralık, 14.00 · A
- **Akış:** Haftalık görüşme; çerçeve + kasa gözlemi; Haluk izler.
- **Diyalog:** C4 §17.2. *"Bundan emin misin?"*
- **Ödül:** `F_KASA_TARIH`.
- **Varlık:** PRP_CERCEVE_SUKUN_2009, PRP_KASA_6HANE.

### SCN_17_03 — H13: Kasa
- **Diyalog:** F §H13.

### SCN_17_04 — Haluk ile Son Çay
- **Mekân:** ENV_BASHEKIM_Y1 · 13 Aralık 07.30 · B
- **Diyalog:** C4 §17.4. *"Gerçek, kendimizi ikna ettiğimiz şeydir."*
- **Etkileşim:** [Reddet][Düşünüyorum][Sessiz kal].
- **Varlık:** kayıt cihazı yeşil ışık.

---

# BÖLÜM 18 — "GEÇ"

### SCN_18_01 — Belirtiler Ağırlaşıyor
- **Sistem:** Kademe 5–6 (ses uzak, sallantı, parlak etkileşim).

### SCN_18_02 — Başhekim Odası (Kasa)
- **Mekân:** ENV_BASHEKIM_Y1 · B
- **Etkileşim:** Kasa 1-2-0-3-0-9; üçgen anahtar.
- **Ödül:** 4 ampul, DOC_ONAY_DEFTERI, fotoğraf.
- **Varlık:** PRP_AMPUL_SAFAK ×4, DOC_ONAY_DEFTERI, PRP_FOTO_ILK_GRUP.

### SCN_18_03 — K2'de Şafak
- **Karakter:** Kael, Barış
- **Akış:** Kael içer; etki yok; "72 saat geçti."
- **Diyalog:** C4 §18.3. *"Biliyordum. Ama denemem gerekiyordu."*
- **Ses/Görsel:** Monitör çizgisi; **hiçbir acı görüntüsü yok.**

### SCN_18_04 — Üç Ampul
- **Akış:** Barış üç hastaya verir; ritim düzenlenir; uyanırlar.
- **Ödül:** `F_HASTALAR_UYANDI`.

---

# BÖLÜM 19 — "SON AKŞAM / GÜN BATARKEN"

### SCN_19_01 — Yetkililer
- **Mekân:** ENV_GIRIS_Y1 · 18.40 · B
- **Akış:** Denetim ekibi; tanıklar; mini konuşmalar (Zeki, Hatice, Aysel, Rıfat).

### SCN_19_02 — Haluk
- **Mekân:** ENV_BASHEKIM_Y1
- **Diyalog:** C4 §19.2. *"Kimse bu ağaca su vermeyecek, değil mi?"*

### SCN_19_03 — K2 Boşalıyor
- **Karakter:** Nuray, Kael, Orhan
- **Diyalog:** C4 §19.3. *"Üçgen gider. Ama telefon da çalar."*

### SCN_19_04 — Son Akşam (A)
- **Mekân:** ENV_ODA214_Y0, ENV_GUN_SALONU_Y0, ENV_KOSE_Y0 · 13 Aralık 17.30–23.00 · A
- **Akış:** Nehir (omuz), Orhan (bilek), Aysel (kartpostal), pencere (ağaç).
- **Diyalog:** C4 §19.4a–d.
- **Ödül:** `F_KARTPOSTAL_AYSEL`.

### SCN_19_05 — Çıkış
- **Mekân:** ENV_GIRIS_Y1, bahçe · 01.10 · B
- **Akış:** Aysel kartpostalı verir; arka kapı açık.
- **Diyalog:** C4 §19.5.

---

# BÖLÜM 20 — "ÜÇ"

### SCN_20_01 — Kimsesizler Mezarlığı
- **Mekân:** ENV_MEZARLIK · 14 Aralık 02.10 · B
- **Akış:** Yürüyüş; K-17; Defne'nin köprüsü; kartpostal bırakma; sessizlik.
- **Etkileşim:** Tek buton "bırak."
- **Ses/Görsel:** Yağmur, çeşme, uzak köpek; **müzik yok.**

### SCN_20_02 — Kayıp On İki Dakika (A)
- **Mekân:** ENV_ARSIV_KORIDOR_Y0 · A
- **Karakter:** Veyra, Nuray, Aysel
- **Akış:** Telefon çalar; "Son bir kez."
- **Diyalog:** C4 §20.2.

### SCN_20_03 — Son Telefon (H-SON)
- **Mekân:** iki ekran (ayrık)
- **Diyalog:** F §H-SON (**birebir, hiçbir değişiklik yok**).
- **Sistem:** Hat paraziti **yok**; seçenek yok; ses sohbeti kesilmez.

### SCN_20_04 — Kael'in Düşüşü
- **Akış:** Yavaş düşüş; telefon ekranı söner.
- **İsteğe bağlı:** "…Üç."
- **Ses/Görsel:** **Çarpma sesi yok.** Kan/yaralanma yok.

---

# FİNAL

### SCN_F_01 — Kamera Açılır
- **Mekân:** ENV_FINAL_ODA
- **Akış:** Kamera yukarı çekilir; mezarlık beyazlaşır; bej oda.
- **Varlık:** ENV_FINAL_ODA (yatak, masa, 2 plastik bardak, pencere: ağaç + su deposu, saat 16.40), PRP_BILEKLIK_FINAL.
- **Ses/Görsel:** Floresan cızırtısı; müzik yok.

### SCN_F_02 — Görevli ve Hemşire
- **Karakter:** CHR_GOREVLI, CHR_HEMSIRE_FINAL, Kael
- **Diyalog:** C4 §F.2. *"Kael? Yine uzun zamandır aynı noktaya bakıyorsun." / "Bu sefer gerçekten bulmuştum onu…"*
- **Kontrol:** Yok.

### SCN_F_03 — Son Kare
- **Akış:** Yaklaşma; yüz; ses kesilir; ekran kararır.
- **İsteğe bağlı:** Kredi sırasında uzaktan telefon sesi (bir kez).

---

# EK 1. MEKÂN FARK TABLOSU (Yıl 0 → Yıl 1)

| Mekân | Yıl 0 | Yıl 1 |
|---|---|---|
| Oda 214 | Veyra + Nehir; dolap arka tahta gevşek; sembol taslakları | Kilitli ("Bakımda"); çarşaf yeni; Not-1 hâlâ içeride |
| Oda 216 | Defne'nin odası, resimler | Depo gibi; Defne'nin köprü kazıması |
| Dinlenme köşesi | Çalışan duvar telefonu | Kesik kablo, boş priz |
| Arşiv koridoru telefonu | Çalışır | Kesik kablo |
| Hemşire istasyonu duvarı | Saat; anahtar saatin arkasında | Yangın panosu; anahtar bir karo aşağıda |
| 3-B / Elektrik Panosu | "Fizik Tedavi — Kapalı" levhası | "Elektrik Panosu" yeni kapı, yeni tuş takımı |
| Bahçe ankesörlü | Çalışır | Hoparlörü bantlı, kapalı |
| Mutfak | Efsane kâğıdı kapak arkasında | Efsane yok |
| Terapi balkon mandalı | Sıkı → Veyra gevşetir | Gevşek (kalıcı) |
| Başhekim odası | Çerçeve duvarda | Çerçeve ve kasa yerinde (Veyra'nın tarifine göre); bonsai |
| Mezarlık | — | K-14…K-17 numaralı taşlar |

---

# EK 2. TAM BAYRAK LİSTESİ

`F_KARTPOSTAL_TAM`, `F_KARO_56`, `F_NOT1_KONDU`, `F_DOLAP_ACIK`, `F_SAAT_ANAHTAR_BULUNDU`, `F_214_ACIK`, `F_SS0417_BULUNDU`, `F_MINE_KANIT`, `F_PANO_ACIK`, `F_K2_GIRILDI`, `F_EKSIK_GUN`, `F_ILAC_TERS`, `F_BELIRTI_KADEME` (1–6), `F_MAVI_ETIKET`, `F_MANDAL_GEVSEK`, `F_NURAY_YAKALANDI`, `F_KASA_TARIH`, `F_ANAHTARLIK_KAEL`, `F_SAFAK_ICILDI`, `F_HASTALAR_UYANDI`, `F_KARTPOSTAL_AYSEL`, `F_MEZAR_ACIK`.

---

# EK 3. ÖZET VARLIK İNDEKSİ

### Karakterler
Veyra, Kael, Nuray, Haluk, Nehir, Defne, Aysel, Orhan, Dr. Ece, Zeki, Barış, Gül, Cemal, Rıfat, Hatice, Meltem, Tuna, 3 uyuyan hasta (R., B., M.), görevli, final hemşiresi, denetçiler, figüranlar.

### Ana mekânlar (her biri _Y0 / _Y1)
Oda 214/212/209/216, gün salonu, yemekhane, mutfak, hemşire istasyonu, dinlenme köşesi, arşiv + arşiv koridoru, zemin koridor, terapi + balkon, Nuray odası, Başhekim odası, müdür odası, resepsiyon, bekleme, bahçe + ankesörlü, **K2** (yalnız Y1), mezarlık, Kael'in dairesi, imar arşivi, final odası.

### Kilit proplar
Kartpostal, Veyra'nın defteri, Not-1, üçgen plaketli anahtarlık, 3 düğmeli dolap plakası, 4 renkli tuş takımı, dosya kapakları, SS-0417/0534 dosyaları, Şafak ampulleri, çerçeve+kasa, kayıt cihazı, yapışkan sembolleri, bileklikler, saksı, mavi etiketli tepsi.

### Ses (özet)
SFX_TEKERLEK (bir tekerlek tıkırtılı), SFX_FLORESAN (cızırtı), VFX_TIK (hat tıkı), SFX_KUM (hat paraziti), SFX_KILIT_MELODI, SFX_YAGMUR, SFX_CESME, telefon zilleri (iki tip: sıcak/Hat), monitör bip, uzak ayak sesleri.
**Müzik:** Yalnızca 2–3 kısa motif (Bölüm 4 sonu, Bölüm 8.7 el hareketi, Bölüm 18 sonu). **Mezarlık ve Final: müzik yok.**

---

# EK 4. ÜRETİM NOTLARI
1. **Şiddet güvencesi:** Hiçbir sahnede silah/dövüş/kan/doğrudan saldırı/grafik acı olmayacaktır. Kontrol listesi (D §8).
2. **Ruhsal sağlık temsili:** Karakterlerin hiçbiri tanı etiketi taşımaz; Final'de görevli ve hemşire şefkatlidir (Öneri 2 onaya bağlı).
3. **Test odak noktaları:** Çevrimdışı partner (Öneri 3), Kum Sesi uygulaması, Hat saat penceresi senkronizasyonu, Yankı bayrakları.
4. **Önerilen üretim sırası:** Bölüm 1–4 dikey dilim (Veyra + Kael Yıl 0) → Hat sistemi → Bölüm 6–9 (kritik) → Bölüm 11–18 → Bölüm 20 ve Final.
