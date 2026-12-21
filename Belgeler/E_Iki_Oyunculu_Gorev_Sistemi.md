# E. SESSİZ SERVİS — İki Oyunculu Görev Sistemi

> Bulmaca adları ve sahne numaraları C1–C4 ve D dosyasıyla aynıdır.

---

## 1. TASARIM İLKELERİ

1. **Asimetri, eşitlik:** Veyra ve Kael farklı şeyler görür, farklı şeyler yapar; ama hiçbirinin rolü ikincil değildir.
2. **Kimse beklemez:** Her bölümde iki oyuncunun da **ana görevi** ve **yan görev havuzu** vardır. Hat hazır olunca ikisine de bildirim gelir.
3. **Bilgi sözle geçer:** Her oyuncu belgeyi yalnızca **kendi ekranında** görür. Diğerine **tarif** eder. Oyunda "ekranı paylaş", "fotoğraf gönder", "metni kopyala" yoktur. (Hat Kuralı 6.)
4. **Geçmişin eylemi geleceğin durumunu değiştirir; tersi olmaz.** Veyra'nın eylemleri Kael'in zamanında **anında** görünür ("yankı"); Kael'in eylemleri Veyra'nın zamanını etkilemez.
5. **Bulmaca hikâyeye hizmet eder.** Her bulmaca bir sırrı açar ya da bir duyguyu derinleştirir.
6. **Tek başına çözülemez, ama sürükleyici de değildir.** Her bulmacada **ikinci oyuncunun bilgisi şart**, ama çözüm tek bir "doğru cevap" değil, **birlikte düşünmedir.**

---

## 2. OYUN İÇİ ARAÇLAR

| Araç | Veyra | Kael | Not |
|---|---|---|---|
| **Defter** | Lacivert defter; otomatik not + elle yazı + Çelişki Panosu | Kael'in Defteri; aynı sistem | Defterler **paylaşılmaz.** |
| **Dinle** (basılı tut) | Kapı arkası, uzak sesler | Aynı | Titreşim halkası dolar |
| **Karo ölçer** | Veyra'nın "adım/karo sayma" göstergesi | Yok | 3.3 ve 9B için |
| **Telefon** | Yıl 0: sıradan görüşme / Hat Noktası | Yıl 1: telefon (Hat dışında kamera) | Hat Noktaları dışında arama yok |
| **Hat Göstergesi** | Işık "tık", saat penceresi | Aynı | 02.10–03.40 |
| **Çelişki Panosu** | İki kartı bağla → soru | Aynı | Veyra'nın tarafı daha **gözlemsel**, Kael'in tarafı **belgesel** |
| **Yankı bildirimi** | Eylemin Kael'in zamanında değiştirdiği nesne | Nesnenin değiştiği anı gösterir | Veyra eyleme **yankı** ikonuyla işaret konur |

### 2.1 Hat arayüzü
- İki oyuncu **oyun içi sesli sohbet**te konuşur; Kael'in ekranında Veyra'nın sesi **telefon filtresiyle**, Veyra'nın ekranında Kael'in sesi **telefon filtresiyle** gelir.
- **Kum Sesi:** Gelecek bilgisi (ölüm, tarih, sonuç) söylenmek istendiğinde ses filtresi **keser**. Oyuncu istediği kadar denesin; ceza yoktur.
- **Diyalog tekerleği:** Oyuncular konuşmak yerine **hazır cümle seçenekleri** de kullanabilir (sessiz oynayanlar için).

### 2.2 "Ayrılık" ekranı
Bölüm 1–4, 5, 9, 12, 13, 16, 18 gibi bölümlerde ekran **iki parçaya** bölünebilir (Veyra solda/Kael sağda). Bu, yalnızca **sinematik ve ortak sahneler** içindir; oynanışta her oyuncu **tam ekran** görür.

---

## 3. "KİMSE BEKLEMEZ" KURALLARI

| Durum | Çözüm |
|---|---|
| Diğer oyuncunun bilgisi gerekiyor | Oyuncu **yan görev** yapar; Hat bildirimi hazır olunca düşer |
| Veyra'nın eylemi bekleniyor (ör. Mandal) | Kael'in ekranında **"Yankı bekleniyor"**; Kael bu sürede **Ece** ile konuşur, Barış'ı arar vb. |
| Hat saati (02.10) | Oyun içi saat **hızlanır**; oyuncular **"Hat'ı bekle"** düğmesiyle hazır olurlar. İki oyuncu da onaylayınca **tık** |
| Bir oyuncu çevrimdışı | **Öneri 3** (kayıtlı partner, bkz. 00 dosyası) onaylanırsa uygulanır |

**Yan görev havuzu örnekleri**
- **Veyra:** Nehir ile sohbet, Orhan'ın çizimleri, Defne'nin köprüsü, Mine'nin izi, Aysel'in çayı, Çelişki Panosu.
- **Kael:** Hatice ile sohbet, Zeki'nin raflarına bakış, Ece ile terapi, Orhan, Rıfat'ın nöbet rotası, Defter'i düzenleme.

---

## 4. BÖLÜM BAZLI ROL DAĞILIMI

| Bölüm | Veyra (A) — ana | Kael (B) — ana | Ortak an |
|---|---|---|---|
| 1 | Hastane günü, Nehir, Orhan, Ece, telefon | Kael'in dairesi; kitabevi araştırması | **Mavi … Sayfa** |
| 2 | Defne'nin yokluğu, arşiv dinleme, Nuray'ın kutuları, dosya | İmar arşivi, ruhsat, plan | Telefon (Defne) |
| 3 | Çelişki Panosu, Nehir, gece Servis, Aysel, Ece, Cemal | Plan ölçüsü, kupür | **Adım ve Plan** |
| 4 | Not-1, Orhan, son telefon, **gece** | **Bekleme**, haber | Son sıradan telefon |
| 5 | Mine'nin izi, kayıp gün | Mesaj, kupür, iş yeri | **Telefon çalıyor** (ayrık ekran) |
| 6 | Hat'ta Veyra (dinleme/anlatma) | Hat'ta Kael (sorular) | **İlk Hat** |
| 7 | Dosya numarası, Defter | Resepsiyon, Nuray | **Yarım Numara** |
| 8 | Yıl 0'da köşe, Defne'nin odası | Hastaneye yerleşme, Aysel, Orhan, Hatice | **El hareketi (H3)** |
| 9 | Arşiv 19.00, saat arkası, koridor | Arşiv 19.00, 214, Not-1 | **Üç Düğme, Saatin Arkası, Bir Numara İki Kayıt** |
| 10 | Mine'nin Defter satırları, Hat | Arşiv, Zeki, Elektrik Panosu | **Mine'nin İki Günü** |
| 11 | Temizlik dolabı, melodi | Panoya yaklaşma, K2 | **Sessiz Melodi** |
| 12 | Defter belirtileri, Hat | K2 dosyaları, Barış | **Eksik Sayfa** |
| 13 | Mavi etiket hatırası, Hat | Boş saksı, tepsi, belirti | Hat (belirtiler) |
| 14 | Hat, Nehir/Aysel yan | Haluk, hafıza boşluğu | **"O zaman birlikte buluruz"** |
| 15 | Mutfak efsanesi, Hat | Mutfak defteri, 216, K2 | **Mavi Etiket** |
| 16 | **Mandal** (terapi) | Ece, Nuray'ın odası, K2 koşusu | **Mandal** |
| 17 | **Haluk görüşmesi** (çerçeve/kasa) | Cemal, Haluk ile son çay | **Çerçeveli Tarih** (H13) |
| 18 | (kısa sakin gün) | Kasa, K2, Şafak | Zincir (ortak bilgi daha önce toplanmış) |
| 19 | **Son Akşam** | Yetkililer, tanıklar, çıkış | — |
| 20 | **Kayıp 12 dakika, son çağrı** | **Mezarlık, son çağrı** | **Son telefon** |
| F | — | — | Sinematik (ikisi izler) |

> **Bölüm 4'te** Veyra oyuncusu ölüm gecesine kadar oynar, sonra Nehir'i, Kael oyuncusu bekleme sahnesinde. İkisi de **etkindir**; sessizlik tasarımın parçasıdır.
> **Bölüm 18'de** Veyra oyuncusu için ayrı bir yan akış önerilir: *Veyra'nın "normal" son gün sabahı* (Nehir ile kahvaltı, Defne'nin çizimi). İsterseniz Bölüm 19'daki Son Akşam'a taşınabilir.

---

## 5. ORTAK BULMACALAR (12)

Her bulmaca: **Veyra'nın görevi · Kael'in görevi · Aktarılacak bilgi · Çözüm · Çözümün hikâyeye etkisi · Neden tek başına çözülemez · İpucu kademesi**

### B1 — **Mavi … Sayfa** (Öğretici) — 1.5
| | |
|---|---|
| **Veyra** | Silinmiş kartpostalı tarif eder: "Mavi … Sayfa", çapa, "…koy" ile biten yer adı |
| **Kael** | Dört aday kitabevinden birini seçer (mavi tabela + çapa logosu + "…koy") |
| **Aktarım** | Sözlü tarif ↔ aday listesi |
| **Çözüm** | **Mavi Sayfa Kitabevi — Taşlıkoy** |
| **Etki** | Ortak hayal; kartpostalın silinen kısmı tamamlanır; **tarif–doğrula** döngüsü öğretilir |
| **Neden ikili** | Veyra adı bilmiyor, Kael kartpostalı görmüyor |
| **İpucu** | K1: "Tabelanın rengini düşün." K2: "Logoyu söyle." K3: "Çapa var mı?" |

### B2 — **Adım ve Plan** — 3.3
| | |
|---|---|
| **Veyra** | Yemekhane–bahçe kapısı koridorunu **zemin karolarıyla** sayar: 56 karo × 60 cm = **33,6 m** |
| **Kael** | Resmî planda aynı koridor: **24 m** |
| **Aktarım** | Karo sayısı + ölçek |
| **Çözüm** | **Fark ≈ 10 m** (arşiv–depo duvarı) |
| **Etki** | "Planda olmayan alan" ilk kez ima edilir; boyası farklı duvar bulunur |
| **Neden ikili** | Veyra plana, Kael adıma ulaşamaz |
| **İpucu** | K1: "Karo kaç santim?" K2: "Plan ölçeği?" K3: "İki sayıyı çıkar." |

### B3 — **Yarım Numara** — 7.4
| | |
|---|---|
| **Veyra** | Dosya kapağındaki **V-2144/K** (Defter'inde) |
| **Kael** | Gül'ün masasında bulanık **V-2▒4▒/K** |
| **Aktarım** | Yarım numara ↔ tam numara |
| **Çözüm** | **V-2144/K** |
| **Etki** | "Dosya kapalı"nın yazılı karşılığı; 9C ve 12.1 için anahtar |
| **Neden ikili** | Kael yazamaz/ezberler; Veyra karşı tarafın kâğıdını görmez |

### B4 — **Üç Düğme** (Sembollü dolap) — 9A
| | |
|---|---|
| **Veyra** | Arşivde (19.00 penceresi, 40 sn) plaka: **sol △, orta ○, sağ —**; etiket "Gece Servis — Çizelge"; Zeki'den saklanır |
| **Kael** | Plakada yalnızca orta ○ net; diğerleri aşınmış; **Orhan'ın şiiri:** "Halka bekler, çizgi izler, üçgen gider" |
| **Aktarım** | Düğme yerleri (Veyra) ↔ sıra (şiir/Kael) |
| **Çözüm** | **○ → — → △:** orta → sağ → sol |
| **Etki** | Gece Servis çizelgesi: Mine/Defne tarihleri, **Perşembe/Pazartesi**; Kael **"Veyra — 14 Aralık"ı** görür ve söyleyemez |
| **Neden ikili** | Veyra sırayı bilmiyor; Kael yerleri bilmiyor |
| **İpucu** | K1: "Plakada ne yazıyor?" K2: "Şiir kaç kelime?" K3: "Hangi düğme hangi sembol?" |

### B5 — **Saatin Arkası** — 9B
| | |
|---|---|
| **Veyra** | Hemşire istasyonu duvarı: kapıdan **11 karo**, tavandan **3 karo** aşağı; Aysel'in eli saatin **altına** gidiyor |
| **Kael** | Aynı duvarda saat yok, **yangın panosu**; kanca var, anahtar yok |
| **Aktarım** | Konum tarifi + gözlem ("altına") |
| **Çözüm** | Anahtar **bir karo aşağıda** gizli boşlukta |
| **Etki** | Oda 214 açılır; **Not-1 mektubu** bulunur |
| **Neden ikili** | Konumu yalnızca Veyra bilir; boşluğu yalnızca Kael bulur |

### B6 — **Bir Numara, İki Kayıt** — 9C
| | |
|---|---|
| **Veyra** | Nuray–Barış konuşmasında **"SS" + sıfır-dört-bir-yedi** + "kapatılacak" |
| **Kael** | Arşiv indeksinde **SS-0417** ve **SS-0471** |
| **Aktarım** | Duyulan rakam sırası ↔ iki kart |
| **Çözüm** | **SS-0417** (V-2144/K → devredildi → Bodrum, K2) |
| **Etki** | **K2** adı; Veyra "kapatılacak" kelimesinden ürker |

### B7 — **Mine'nin İki Günü** — 10.2
| | |
|---|---|
| **Veyra** | Defter: "16 Eylül 19.00 — Mine yemekte. 17 Eylül sabah — yatağı boş, çarşaf yeni." |
| **Kael** | **Taburcu formu (18 Eylül)** ve **gizli indeks (17 Eylül, SS-0231)**; kâğıt baskı yılı **bu yıl** |
| **Aktarım** | İki tarih ↔ Veyra'nın gözlemi |
| **Çözüm** | Taburcu formu sonradan düzenlenmiş; Mine 17 Eylül sabahı zaten yok |
| **Etki** | "Kâğıtlar yalan söylüyor" kesinleşir; N.D. imzası araştırılır |

### B8 — **Sessiz Melodi** (Ses bulmacası) — 11.2
| | |
|---|---|
| **Veyra** | Temizlik dolabında kapı kilidinin **5 tonunu** duyar: **alçak, alçak, yüksek, orta, alçak**; bulanık hatırlama nedeniyle Kael'in basışlarını **onaylar/reddeder** |
| **Kael** | Dört renkli düğme (sarı/yeşil/mavi/kırmızı); her biri farklı ton; basıp **Hat'tan dinletir** |
| **Aktarım** | Ton ↔ renk |
| **Çözüm** | **Sarı–Sarı–Mavi–Yeşil–Sarı** |
| **Etki** | Elektrik Panosu kapısı açılır; **iki zamanda aynı ses** |
| **Erişilebilirlik** | Tonların **görsel ritim karşılığı** (titreşim çizgisi) ve **ses ayarı** |

### B9 — **Eksik Sayfa** — 12.3
| | |
|---|---|
| **Veyra** | Defter: günlük belirti notları (3, 5, 7 Aralık…) |
| **Kael** | Gözlem günlüğü: **yedi karışık sayfa**, tarihsiz |
| **Aktarım** | Belirti anlatımı ↔ sayfa sırası |
| **Çözüm** | **12–13 Aralık sayfaları yok** |
| **Etki** | Başhekim'in silme izi (Onay Defteri'nde de bu iki gün boş) |

### B10 — **Mavi Etiket** — 15.1
| | |
|---|---|
| **Veyra** | Mutfak kapağında **efsane kâğıdı:** Mavi=SS, Sarı=gözlem, Yeşil=kontrol |
| **Kael** | Mutfak teslim defteri (renkler var, efsane yok) |
| **Aktarım** | Renk anlamları |
| **Çözüm** | Mavi etiketli üç tepsi: Kael + iki gözlem hastası; imza **"N.D. — onay: H.E."** |
| **Etki** | **Nuray–Haluk bağı** ilk yazılı kanıt; Hatice ifade verir |

### B11 — **Mandal** (Zamanlama) — 16.2
| | |
|---|---|
| **Veyra** | Terapi odasında Ece'nin dışarı çıktığı **90 saniyede** balkon mandalını bozuk parayla gevşetir |
| **Kael** | Aynı pencere sıkıdır; Veyra bitirene kadar **Ece ile konuşur**; sonra pencere aralanır |
| **Aktarım** | İstek (H12 sonu) → eylem → **yankı** |
| **Çözüm** | Nuray'ın odasına giriş |
| **Etki** | "Hocam" defteri, sigorta notu, üçgen anahtarlık; Ece aklanır |

### B12 — **Çerçeveli Tarih / Kasa** (zincir) — 17.2, 17.3, 18.2
| | |
|---|---|
| **Veyra** | Haluk'un odasında **çerçeve (12 Mart 2009)** ve **altı haneli kasa**; "Bundan emin misin?" sırasında gözlem |
| **Kael** | Kasa (altı hane) + **üçgen delikli çekmece**; Nuray'ın üçgen anahtarlığı; Cemal'in yedek anahtarı |
| **Aktarım** | Tarih ↔ kasa; "üçgen" ↔ anahtar |
| **Çözüm** | **120309** + üçgen plaket |
| **Etki** | Dört ampul, Onay Defteri, fotoğraf; **Şafak geç** |

---

## 6. ORTAK SAHNELER (bulmaca olmayan, ama bağımlılık yaratan)

| Sahne | Mekanik | Etki |
|---|---|---|
| **H1** (6.1–6.4) | Kum Sesi öğretisi; saat penceresi | Kural öğrenimi |
| **H3** (8.7) | **El hareketi:** iki oyuncu aynı noktaya elini uzatır; ışık titrer; siluetler üst üste biner | Duygusal bağ |
| **H9** (12.5) | **Cümle tersine döner:** Kael "sakın ilaçlarını iç—" der; Veyra "ilaçlarını iç" duyar | Kader hissi |
| **H11** (14.4) | "Bu gece gerçek ol" | Kael'in direnci |
| **H12** (15.4) | Sözler: "Seni bulduğumda seni göreceğim" | Duygusal yük |
| **H-Son** (20.3) | Parazitsiz konuşma | Final |

---

## 7. ZORLUK, İPUCU VE ERİŞİLEBİLİRLİK

### 7.1 İpucu sistemi (her bulmaca)
- **K1:** Yönlendirici soru ("Tabelayı düşün").
- **K2:** Hangi oyuncunun neyi söylemesi gerektiği.
- **K3:** Hangi iki bilginin bir araya geleceği.
- **Çözüm gösterme yok** (oyunun amacı birlikte düşünme).

### 7.2 Erişilebilirlik
- **Belirtileri Azalt** (Kael): bulanıklık, sallantı, ses filtresi azaltılır; **etkileşim noktaları** her zaman parlak.
- **Altyazı:** tüm konuşmalar, **Kum Sesi'nin hangi kelimeyi kestiği** altyazıda gösterilir.
- **Renk körlüğü:** Sessiz Melodi düğmelerinde **şekil + renk + ton.**
- **Gerilim ayarı:** Gizlenme bölümlerinde "kaçış/ses ipuçları" artırılabilir.
- **Sessiz oyuncu:** Diyalog tekerleği ve hazır cümleler.

### 7.3 Şiddetsizlik güvencesi
- Hiçbir bulmaca **hasar, yaralanma, kan** içermez.
- Gizlenme ve kovalamaca yalnızca **yakalanma ihtimali** (cezası: "sahnenin başına dönüş" ve Nuray'ın **"Ne yapıyorsun?"** diyalogu).

---

## 8. TEMPO TAHMİNİ

| Bölüm | Tahmini süre (2 kişi) | Ağırlık |
|---|---|---|
| 1–4 | 3,5 saat | Keşif/duygu |
| 5–7 | 2 saat | Gizem |
| 8–10 | 3 saat | Bulmaca |
| 11–15 | 3,5 saat | Keşif + baskı |
| 16–19 | 3 saat | Doruk |
| 20 + Final | 40 dk | Duygu |
| **Toplam** | **~16 saat** (ilk oynayış; kısa çıkartma ile ~12) | |

---

## 9. ONAYINIZA SUNULAN
1. **Karo ölçer**, **Yankı bildirimi**, **Ayrık ekran** gibi arayüz fikirleri.
2. **İpucu 3 kademe.**
3. **Bölüm 18'deki Veyra yan akışı** (Son Akşam'a taşınabilir).
4. **Öneri 3** (çevrimdışı partner) hâlâ bekliyor.
