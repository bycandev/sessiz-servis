# H1. SESSİZ SERVİS — Geliştirici Senaryo Dosyası (1/2): Genel Sistemler + Bölüm 1–10

> Bu dosya, oyun geliştiricisinin doğrudan kullanabilmesi için sahneleri **kart** formatında listeler.
> **Diyalog metinleri** burada tekrarlanmaz; her kartta **kaynak dosya + sahne numarası** ve **anahtar replikler** verilir. Tam metin: **C1–C4** (sahne metinleri), **F** (telefon görüşmeleri).
> Bu dosyadaki varlık/ses listeleri **üretim önerisidir**; sanat yönetmeniyle birlikte rafine edilmelidir.

---

## 0. GENEL SİSTEMLER

### 0.1 Roller ve ağ
- **İstemci A = Veyra (Yıl 0)**, **İstemci B = Kael (Yıl 1; Bölüm 1–4'te Yıl 0 hayatı).**
- **Tek yönlü etki:** Veyra'nın eylemleri **dünya durumu bayrakları** (flags) olarak Kael'in dünyasına **anında** yansır. Kael'in eylemleri Veyra'nın dünyasını etkilemez.
- **Ses:** Oyun içi sesli sohbet. **Hat Noktası** dışında oyuncular **birbirini duyar** (normal sohbet). **Hat penceresi** sırasında ses **telefon filtresiyle** gider.
- **Bilgi paylaşımı yok:** Defter, belge, ekran görüntüsü paylaşılmaz.

### 0.2 "Kum Sesi" (teknik uygulama)
Serbest sesli sohbette içerik **algılanamaz.** Bu nedenle:
- **Diyalog tekerleği** satırlarında "gelecek içeriği" olan seçenekler **kum sesiyle** kesilir (ses efekti + altyazıda bulanık kelimeler).
- **"Söylemeye Çalış" düğmesi (yalnızca B):** Basılı tutulursa Kael'in sesi **3 sn** karşı tarafa **statik** olarak gider; bırakınca normale döner. Oyun anlatısında bu, Kael'in yasak şeyi söylemeye çalışmasıdır.
- Önerilen: Hat Noktası'nda **bas-konuş (push-to-talk)**; aksi hâlde oyuncular serbest konuşabilir ama oyun **kritik gelecek bilgisini hiçbir arayüzde göstermez.**

### 0.3 Dünya durumu bayrakları (örnek; tam liste H2'de)
| Bayrak | Anlamı | Kim tetikler | Kim görür |
|---|---|---|---|
| `F_KARTPOSTAL_TAM` | Kartpostalın silik kısmı tamamlandı | Ortak (B1) | Her ikisi |
| `F_KARO_56` | Veyra karo sayısını bildirdi | A | B (hesap açılır) |
| `F_NOT1_KONDU` | Not-1 yerleştirildi | A (4.1) | B (dolapta bulunur, 9B) |
| `F_DOLAP_ACIK` | Üç Düğme çözüldü | B | Her ikisi |
| `F_MANDAL_GEVSEK` | Balkon mandalı gevşedi | A (16.2) | B (H2) |
| `F_KASA_TARIH` | Veyra çerçeve tarihini ezberledi | A (17.2) | B |
| `F_HAT_AKTIF` | Hat penceresi (02.10–03.40) açık | Sistem | Her ikisi |

### 0.4 Kimlik şeması
| Önek | Anlam | Örnek |
|---|---|---|
| `SCN_xx_yy` | Sahne (bölüm_sahne) | SCN_03_03 |
| `DLG_xx_yy_zz` | Diyalog satırı | DLG_01_05_014 |
| `QST_xx_nn` | Görev | QST_03_02 |
| `PZL_nn` | Bulmaca | PZL_02 (Adım ve Plan) |
| `DOC_...` | Belge | DOC_MINE_TABURCU |
| `PRP_...` | Prop | PRP_KARTPOSTAL |
| `CHR_...` | Karakter | CHR_VEYRA |
| `ENV_...` | Mekân | ENV_ODA214_Y0 |
| `SFX_/MUS_/VFX_/UI_` | Ses/Müzik/Efekt/Arayüz | SFX_TEKERLEK |

### 0.5 İki zamanlı mekân kuralı
Her mekân **iki varyantla** üretilir: `_Y0` (Yıl 0) ve `_Y1` (Yıl 1). **Aynı geometri**, farklı **dekor/prop/durum**. Fark listesi H2'nin sonundaki "Mekân Fark Tablosu"ndadır.

### 0.6 Görev türleri
**Ana (A/B)**, **Ortak (O)**, **Yan (Y).** Görev kimliği `QST_xx_nn`. Bir oyuncu ortak görevde beklerken **yan görev** önerilir (E dosyası §3).

### 0.7 Kontrol şeması (özet)
Yürü, bak, **Etkileşim (E)**, **Dinle (basılı tut)**, **Defter (Tab)**, **Telefon/Hat (H)**, **Gizlen (Ctrl)**, **Belirtileri Azalt (menü).**

---

# BÖLÜM 1 — "ÇAY SOĞUMADAN"

### SCN_01_01 — Pencerenin Önü
- **Mekân:** ENV_ODA214_Y0 · **Zaman:** Ekim 1. hafta, 07.10 · **Oyuncu:** A (Veyra) · B: Kael'in dairesi (SCN_01_05 öncesi serbest keşif)
- **Karakter:** Veyra, Nehir
- **Akış:** Uyanış, öğretici; pencere, çekmece (kartpostal), takvim, defter; Nehir ile kısa diyalog; kahvaltı görevi.
- **Diyalog:** C1 §1.1. *"Yine ağacla konuşuyorsun." / "Cevap vermiyor ama dinliyor."*
- **Etkileşim:** Pencere, çekmece→PRP_KARTPOSTAL, takvim, defter.
- **Görev:** QST_01_01 "Kahvaltıya git."
- **Varlık:** CHR_VEYRA, CHR_NEHIR, ENV_ODA214_Y0, PRP_KARTPOSTAL, PRP_DEFTER_VEYRA, ağaç+su deposu manzarası (matte).
- **Ses/Görsel:** Havalandırma, kuş, uzak bardak; **floresan kapalı, doğal ışık.** Müzik yok.

### SCN_01_02 — Küçük Kâğıt Bardak
- **Mekân:** ENV_HEMSIRE_ISTASYON_Y0 · 08.00 · A
- **Karakter:** Veyra, Nuray, Meltem
- **Akış:** İlaç saati; Nuray sıcak; anahtarlığın üçgen plaketi **göze çarpmaz** (yakın çekim 1 sn).
- **Diyalog:** C1 §1.2. *"Burada herkes seni çok seviyor, bilirsin."*
- **Etkileşim:** İlacı içme; Nuray'ın cebine bakma (opsiyonel).
- **Varlık:** CHR_NURAY, CHR_MELTEM, PRP_ANAHTARLIK_NURAY (üçgen plaket), PRP_KAGIT_BARDAK.
- **Ses/Görsel:** Yumuşak sıcak ışık; kâğıt hışırtısı.

### SCN_01_03 — Gün Salonu (Defne ve Orhan)
- **Mekân:** ENV_GUN_SALONU_Y0 · 09.30 · A
- **Karakter:** Veyra, Defne, Orhan, Nehir
- **Akış:** Defne köprü çizer; Orhan üç sembolü çizer; şiir.
- **Diyalog:** C1 §1.3. *"Halka bekler, çizgi izler, üçgen gider."*
- **Etkileşim:** Orhan'ın kâğıdı→Defter'e üç sembol; Defne ile "ev çizme" mini aktivitesi.
- **Varlık:** CHR_DEFNE, CHR_ORHAN, PRP_RESIM_KOPRU, PRP_KAGIT_SEMBOL.
- **Ses/Görsel:** Kalem sesi; sıcak sarı ışık.

### SCN_01_04 — Terapi: "Bugün neyi fark ettin?"
- **Mekân:** ENV_TERAPI_Y0 · 11.00 · A
- **Karakter:** Veyra, Dr. Ece
- **Akış:** Ece sorar; Veyra saat ileri gidiyor der; "Yazma."
- **Diyalog:** C1 §1.4.
- **Etkileşim:** Konuşma seçenekleri (güven göstergesi etkilenmez).
- **Varlık:** CHR_ECE, bitki, kapalı pencere.
- **Ses/Görsel:** Sessiz oda; yankısız.

### SCN_01_05 — İlk Telefon (Mavi … Sayfa) · PZL_01
- **Mekân:** ENV_KOSE_Y0 (A) / ENV_KAEL_DAIRE (B) · 17.00 · **A + B**
- **Karakter:** Veyra, Kael
- **Akış:** Normal telefon; kartpostal tarif; kitabevi adayları; çözüm **Mavi Sayfa — Taşlıkoy.**
- **Diyalog:** C1 §1.5, F §T1. *"Kartpostal var. Yarısı silinmiş…"*
- **Etkileşim:** A: kartpostal yakın inceleme (tarif UI'sı yok; ses). B: harita + dört aday kart.
- **Görev:** QST_01_02 (O) "Kitapçıyı bul."
- **Ödül:** `F_KARTPOSTAL_TAM`.
- **Varlık:** PRP_KARTPOSTAL (iki varyant: silik/tam), UI_HARITA_B, ENV_KAEL_DAIRE.
- **Ses/Görsel:** Telefon sesi sıcak; B'de çay bardağı.

### SCN_01_06 — Gece 02.10
- **Mekân:** ENV_ODA214_Y0 → koridor · gece · A
- **Karakter:** Veyra
- **Akış:** Uykusuzluk; tekerlek sesi; Dinle mekaniği ilk kez.
- **Etkileşim:** Kapıya yaklaş, Dinle.
- **Görev:** QST_01_03 "Sesi dinle."
- **Varlık:** SFX_TEKERLEK (bir tekerlek tıkırdar), SFX_FLORESAN.
- **Ses/Görsel:** Düşük hışırtı; ışık kısık; müzik yok.

---

# BÖLÜM 2 — "ÇARŞAF YENİ"

### SCN_02_01 — Boş Sandalye
- **Mekân:** ENV_YEMEKHANE_Y0, ENV_ODA216_Y0 · 08.00 · A
- **Karakter:** Veyra, Nehir, Meltem
- **Akış:** Defne yok; Meltem "nakledildi"; 216 yeni çarşaf.
- **Diyalog:** C1 §2.1.
- **Etkileşim:** 216'daki köprü çizimi (duvar), çöp sepeti.
- **Varlık:** PRP_COP_SEPETI_BOS, PRP_KOPRU_KAZIMA.
- **Ses/Görsel:** Yemekhane uğultusu **düşük**.

### SCN_02_02 — Çelişki
- **Mekân:** ENV_HEMSIRE_ISTASYON_Y0 · öğleden sonra · A
- **Karakter:** Veyra, Nuray, Aysel
- **Akış:** İkinci soru; Aysel "…Defne diye biri…" duraksar; Nuray "Sen karıştırmış olabilirsin."
- **Diyalog:** C1 §2.2. Diyalog seçenekleri: [Israr et] [Sessiz kal] [Konuyu değiştir].
- **Varlık:** CHR_AYSEL.
- **Ses/Görsel:** Aysel'in nefesi kısa vurgu.

### SCN_02_03 — Orhan'ın Cevabı
- **Mekân:** ENV_GUN_SALONU_Y0 · A
- **Karakter:** Veyra, Orhan
- **Akış:** "Bileğine bak"; Veyra yapışkanı görür (○); △ parçası ipucu.
- **Diyalog:** C1 §2.3.
- **Etkileşim:** Bileklik kaldır.
- **Varlık:** PRP_BILEKLIK, PRP_YAPISKAN_O/-/Δ.

### SCN_02_04 — Arşiv Koridoru (Dinleme)
- **Mekân:** ENV_ARSIV_KORIDOR_Y0 · 18.20 · A
- **Karakter:** Nuray, Barış, Zeki (ses); Veyra
- **Akış:** Gizlenme + Dinle; kelimeler: "ilk grup", "yedi dosya", "perşembe", "Sükûn", "onay"; Zeki'nin kartı düşer ("ZK-3").
- **Diyalog:** C1 §2.4.
- **Etkileşim:** Dinleme çubuğu; gizlenme (raf arası).
- **Görev:** QST_02_01 "Konuşmayı dinle."
- **Varlık:** CHR_BARIS, CHR_ZEKI, PRP_KART_ZK3.
- **Ses/Görsel:** Parçalı ses; kapı gıcırtısı.

### SCN_02_05 — Taşınan Kutular
- **Mekân:** merdiven / 3-B önü · A
- **Karakter:** Nuray
- **Akış:** Nuray mavi etiketli kolileri 3-B'ye taşır.
- **Varlık:** PRP_KOLI_MAVI, ENV_3B_KAPI.

### SCN_02_06 — Kael'in Dışarıdaki Araştırması
- **Mekân:** ENV_IMAR_ARSIV · gündüz · B
- **Karakter:** Kael
- **Akış:** Ruhsat, plan, gece vardiyası ilanları.
- **Etkileşim:** Raf tarama; plan masası; internet ekranı.
- **Görev:** QST_02_02 (B) "Ruhsat ve planı bul."
- **Ödül:** DOC_PLAN_HASTANE.
- **Varlık:** UI_BILGISAYAR, DOC_RUHSAT, DOC_PLAN_HASTANE.

### SCN_02_07 — Dosya
- **Mekân:** ENV_HEMSIRE_ISTASYON_Y0 · akşam · A
- **Akış:** Dosya: "Acil durumda aranacak kişi" beyaz kapatılmış.
- **Diyalog:** C1 §2.7. *"Ben böyle yazmadım."*
- **Etkileşim:** Dosyayı aç.
- **Görev:** QST_02_03 "Dosyana bak."
- **Varlık:** DOC_DOSYA_VEYRA.

### SCN_02_08 — Telefon: "Kırmızı çay"
- **Mekân:** köşe · 17.00 · **A + B**
- **Diyalog:** F §T4.
- **Ödül:** Gizli kod "kırmızı çay" (Defter).

---

# BÖLÜM 3 — "ON METRE"

### SCN_03_01 — Çelişki Panosu
- **Mekân:** Defter UI · A
- **Akış:** Panonun öğretici kartı.
- **Varlık:** UI_CELISKI_PANOSU.

### SCN_03_02 — Nehir'in Korkusu
- **Mekân:** ENV_ODA214_Y0 · gece · A
- **Diyalog:** C1 §3.2. *"Biri kayboluyor ve bizim hastane bir an bile durmuyor."*
- **Bulgu:** Mine.

### SCN_03_03 — Adım ve Plan · PZL_02
- **Mekân:** ENV_ZEMIN_KORIDOR_Y0 (A) / ENV_IMAR_ARSIV (B) · **A + B**
- **Akış:** A karoları sayar (56); B planı ölçer (24 m); fark 10 m.
- **Etkileşim:** A: karo sayacı; B: ölçek çizgisi.
- **Görev:** QST_03_01 (O).
- **Ödül:** `F_KARO_56`, DOC_PLAN_FARKI.
- **Varlık:** UI_KARO_SAYAC, PRP_ZEMIN_KARO.

### SCN_03_04 — Gece Sesi (Sessiz Servis)
- **Mekân:** 2. kat koridoru · 02.10 · A
- **Karakter:** Veyra, Nehir, Aysel, Nuray, hasta (△)
- **Akış:** Kapı aralığından araba geçer; "Servis sessiz olsun."
- **Diyalog:** C1 §3.4.
- **Varlık:** PRP_ARABA_SESSIZ_SERVIS, CHR_HASTA_FIGURAN.
- **Ses/Görsel:** SFX_TEKERLEK (tıkırtı); hasta **uyuyor**.

### SCN_03_05 — Aysel'in Çayı
- **Mekân:** ENV_KOSE_Y0 · gece
- **Diyalog:** C1 §3.5. *"Burada bazı şeyleri görmemek bir yetenektir."*
- **Ödül:** Arşiv 19.00 ipucu.

### SCN_03_06 — Dr. Ece (Yanlış şüphe)
- **Mekân:** 1. kat koridoru · gece
- **Diyalog:** C1 §3.6.

### SCN_03_07 — Cemal Bey (Yanlış şüphe)
- **Mekân:** bahçe/idari · gündüz
- **Diyalog:** C1 §3.7.
- **Varlık:** CHR_CEMAL, DOC_BUTCE_SK.

### SCN_03_08 — Yapışkan
- **Mekân:** ENV_ODA214_Y0 · sabah
- **Akış:** Veyra'nın yapışkanı "—".

### SCN_03_09 — Telefon: "Bu aralar sesin farklı"
- **Diyalog:** F §T5.

---

# BÖLÜM 4 — "ARAMAYAN TELEFON"

### SCN_04_01 — İz Bırakmak
- **Mekân:** ENV_ODA214_Y0 · A
- **Akış:** Not-1 yerleştirme; semboller dolap kapağında; anahtar ipucu Defter'e.
- **Diyalog:** C1 §4.1.
- **Ödül:** `F_NOT1_KONDU`.
- **Varlık:** DOC_NOT1 (el yazısı), PRP_DOLAP_ARKA_TAHTA.

### SCN_04_02 — Orhan'ın Son Sözü
- **Diyalog:** C1 §4.2. *"Kendini aramayan telefon."*

### SCN_04_03 — Son Normal Telefon
- **Mekân:** bahçe ankesörlü · 17.00 · **A + B**
- **Diyalog:** F §T6. **"Üç" söylenmez; seçenek sunulmaz.**
- **Ses/Görsel:** Soğuk bahçe ışığı, çeşme.

### SCN_04_04 — 02.10 (Gösterilmeyen sahne)
- **Mekân:** 214 → koridor → merdiven → arşiv kor. · A
- **Akış:** Araba durur; Aysel; Nuray "Gel." **Kamera karartılır;** (C4 Bölüm 20'de "kayıp 12 dk" eklenecek).
- **Etkileşim:** Sabit yürüyüş; kararlılık hissi.
- **Ses/Görsel:** **Hiçbir fiziksel sahne yok.** Sadece kapı, uzakta çalan telefon, tekerlek.

### SCN_04_05 — Boş Oda (Nehir)
- **Mekân:** ENV_ODA214_Y0 · sabah · A (Nehir kontrol)
- **Karakter:** Nehir, Nuray, Meltem
- **Diyalog:** C1 §4.5.
- **Etkileşim:** Oda dolaşımı; dolap arka tahtasına **dokunulamaz.**

### SCN_04_06 — Telefon (Kael bekler)
- **Mekân:** ENV_KAEL_DAIRE · 17.00–18.15 · B
- **Akış:** 75 dk **gerçek zamanlı sıkıştırılmış** bekleme (~2 dk oyun süresi); telefon çalar.
- **Diyalog:** F §K1.
- **Varlık:** UI_BEKLEME_SAAT.

### SCN_04_07 — Kaydın Yazılışı
- **Mekân:** Başhekim odası (yalnızca kalem + kâğıt) · ses
- **Diyalog:** C1 §4.7. *"Bu bir kayıp değil. Bu bir veri."*
- **Ses/Görsel:** Kalem sesi; **yüz görünmez.**

---

# BÖLÜM 5 — "SON GÖRÜLME"

### SCN_05_01 — Bir Yıl Sonra
- **Mekân:** ENV_KAEL_DAIRE · sabah · B
- **Akış:** İki fincan; mesaj geçmişi; takvim; çekmece (otobüs bileti).
- **Diyalog:** C2 §5.1.
- **Varlık:** PRP_FINCAN_IKI, UI_TELEFON_ESKI_MESAJ.

### SCN_05_02 — Veyra'nın Aynı Günü · QST_05_01
- **Mekân:** ENV_ODA209_Y0 · 3 Kasım · A
- **Akış:** Mine'nin izi: radyatör altında △ ve "17.9".
- **Ödül:** Defter: Mine — 17 Eylül — △.

### SCN_05_03 — Mesaj · "Mesajın İzi"
- **Mekân:** Kael'in yatak odası · 11 Kasım 02.10 · B
- **Akış:** Mesaj; "Kırmızı çay?" cevapsız; numara kullanılmıyor.
- **Diyalog:** C2 §5.3. Mesaj metni: *"Beni gerçekten tanıdığını düşünüyorsan…"*
- **Varlık:** UI_MESAJ_EKRAN, profil fotoğrafı: boş çerçeve.

### SCN_05_04 — İki Gün
- **Mekân:** ENV_IMAR_ARSIV · B
- **Karakter:** Kael, Tuna
- **Akış:** Haber kupürü: ağaç + su deposu arka planda.

### SCN_05_05 — İki Ekran
- **Mekân:** Köşe (A) / yatak odası (B) · **A + B** · **ayrık ekran**
- **Akış:** İkisi aynı anda telefonun çalmasına yaklaşır.

---

# BÖLÜM 6 — "ALO?"

### SCN_06_01 — "Alo?"
- **Mekân:** ENV_KOSE_Y0 / ENV_KAEL_DAIRE · **A + B**
- **Diyalog:** F §H1. **Kum Sesi ilk kullanım.**
- **Etkileşim:** B: diyalog tekerleği [Gerçeği söyle][Yalanla değiştir][Sessiz kal].

### SCN_06_02 — Doğrulama: Kırmızı Çay
- **Diyalog:** F §H1.

### SCN_06_03 — Veyra'nın Anlattıkları
- **Etkileşim:** B soru seçer; Defter girişleri iki taraf.

### SCN_06_04 — Sessiz Saat
- **Akış:** Işık "tık"; hat kesilir.
- **Varlık:** UI_HAT_SAAT, VFX_TIK.

### SCN_06_05 — Karar
- **Mekân:** Kael'in yatak odası · B
- **Akış:** "Gitmek / Gitmemek" seçeneği (sonuç sabit).

---

# BÖLÜM 7 — "DOSYA KAPALI"

### SCN_07_01 — Kapıda
- **Mekân:** ENV_BAHCE_Y1, ENV_GIRIS_Y1 · B
- **Akış:** Ağaç, su deposu, ankesörlü telefon (bantlı).

### SCN_07_02 — Resepsiyon
- **Karakter:** Kael, Gül
- **Diyalog:** C2 §7.2.
- **Varlık:** CHR_GUL, ENV_RESEPSIYON_Y1.

### SCN_07_03 — Nuray (Yumuşak Duvar)
- **Karakter:** Kael, Nuray, Rıfat
- **Diyalog:** C2 §7.3. *"Bazen insanlar planlarını biz bile bilmeden değiştirir."*
- **Etkileşim:** Nuray'ın bakışını takip (şiddetsiz gerilim).

### SCN_07_04 — Yarım Numara · PZL_03
- **Mekân:** Resepsiyon masası (B) / hemşire istasyonu (A) · **A + B**
- **Çözüm:** V-2144/K.
- **Varlık:** PRP_POSTIT_YARIM.

### SCN_07_05 — H2: "Hastaneye gittim"
- **Diyalog:** F §H2.

---

# BÖLÜM 8 — "ODA 212"

### SCN_08_00 — Anlatısal Atlama
- **Akış:** Kalem + form başlığı "Yatış ve gözlem"; siyah ekran; yazı: *Kael bir süreliğine kalacaktır.*
- **Not:** **Gerçek yöntem gösterilmez.**

### SCN_08_01 — Karşılama (Haluk)
- **Mekân:** ENV_BASHEKIM_Y1
- **Diyalog:** C2 §8.1. *"Bazen sorular acıyı büyütür."*
- **Varlık:** CHR_HALUK, bonsai.

### SCN_08_02 — Oda 212 ve İlaç
- **Mekân:** ENV_ODA212_Y1
- **Karakter:** Kael, Nuray
- **Etkileşim:** Saksı, pencere, bileklik.

### SCN_08_03 — 214
- **Karakter:** Kael, Aysel
- **Diyalog:** C2 §8.3.
- **Varlık:** DOC_BAKIMDA_KAGIT.

### SCN_08_04 — Orhan (Yıl 1)
- **Diyalog:** C2 §8.4. *"Telefon sesi gibi birisi."*

### SCN_08_05 — Mutfak
- **Karakter:** Kael, Hatice
- **Diyalog:** C2 §8.5.
- **Varlık:** CHR_HATICE, ENV_MUTFAK_Y1.

### SCN_08_06 — Dinlenme Köşesi (Y1)
- **Mekân:** ENV_KOSE_Y1
- **Akış:** Kesik kablo, boş priz; Kael elini geçirince ışık "tık."
- **Ödül:** Defter: Hat Noktası.

### SCN_08_07 — H3: Aynı Köşe
- **Mekân:** ENV_KOSE_Y0/Y1 · **A + B**
- **Akış:** Gizlenme (B); el hareketi; araba sesi.
- **Diyalog:** F §H3.
- **Varlık:** VFX_EL_SILUET (iki siluet üst üste biner, dokunmaz).

---

# BÖLÜM 9 — "ZAMANIN İKİ YAKASI"

### SCN_09_00 — 19.00 Penceresi
- **Mekân:** ENV_ARSIV_Y0 / Y1 · **A + B**
- **Akış:** Her iki zamanda yemek arabası arşiv kapısını açık bırakır.

### SCN_09A — Üç Düğme · PZL_04
- **Mekân:** ENV_ARSIV_DOLAP_Y0/Y1
- **Akış:** A düğmeleri ezberler (40 sn, Zeki'den saklanır); B şiiri uygular; **H4**.
- **Çözüm:** orta → sağ → sol.
- **Ödül:** DOC_SERVIS_CIZELGE; `F_DOLAP_ACIK`.
- **Varlık:** PRP_DOLAP_PLAKA_3DUGME (iki varyant), DOC_SERVIS_CIZELGE (Mine, Defne, "Veyra — 14 Aralık").
- **Not:** B'nin "Söylemeye Çalış" düğmesi bu sahnede aktif.

### SCN_09B — Saatin Arkası · PZL_05
- **Mekân:** ENV_HEMSIRE_ISTASYON_Y0/Y1 → ENV_ODA214_Y1
- **Akış:** A: 11 karo/3 karo; B: bir karo aşağı; 214 açılır; Not-1 mektubu.
- **Diyalog:** F §H5; C2 §9B (mektup).
- **Ödül:** DOC_NOT1, QST_09_02.

### SCN_09C — Bir Numara, İki Kayıt · PZL_06
- **Mekân:** ENV_ARSIV_KORIDOR_Y0 / ENV_ARSIV_Y1
- **Akış:** A dinler; B kartları karşılaştırır; **H6.**
- **Çözüm:** SS-0417 → "Bodrum, K2."
- **Ödül:** DOC_INDEKS_SS0417.

---

# BÖLÜM 10 — "TUTARSIZ TARİHLER"

### SCN_10_01 — İlacı Saksıya
- **Mekân:** ENV_ODA212_Y1 · B
- **Etkileşim:** İlacı saksıya gizleme (gizlenme mekaniği).
- **Varlık:** PRP_SAKSI_ILAC.

### SCN_10_02 — Mine'nin İki Günü · PZL_07
- **Mekân:** ENV_ARSIV_Y1 (B) / Defter (A) · **A + B**
- **Akış:** Taburcu formu (18 Eylül) vs indeks (17 Eylül) vs Veyra gözlemi.
- **Ödül:** DOC_MINE_TABURCU, DOC_MINE_INDEKS.

### SCN_10_03 — Ece'yi İzlemek
- **Akış:** Fotokopi çekerken Ece; gizlenme.

### SCN_10_04 — Zeki'nin Cesareti
- **Diyalog:** C2 §10.4. *"Çünkü sen onun sesini taşıyorsun."*
- **Ödül:** DOC_KAPAK_V2144.

### SCN_10_05 — On Metre (Y1)
- **Mekân:** ENV_ZEMIN_KORIDOR_Y1
- **Akış:** Karo sayımı; "Elektrik Panosu" kapısı; havalandırma uğultusu.
- **Varlık:** PRP_PANO_KAPI_YENI.

### SCN_10_06 — H7: "Söz mü?"
- **Diyalog:** F §H7. Bölüm sonu: Nuray'ın saksıya bakışı.
