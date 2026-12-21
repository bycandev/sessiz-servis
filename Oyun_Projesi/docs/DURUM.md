# Durum — gerçekten var olanlar ve olmayanlar

## VAR (oyunda çalışıyor, test edildi)
- 25 adet CC0 3B model (Poly Haven) ve 9 PBR doku; `assets/LICENSES.md`.
- Koridor + arşiv mekânı, iki zaman varyantı, gerçek ışıklar, floresan, sis, SSAO.
- Etkileşimler, Hat paneli, belge, dolap bulmacası, sonuç ekranı.
- **İki oyunculu ENet bağlantısı (LAN/çevrim içi):** Sıla=sunucu, Alp=istemci, aynı oturumda eşzamanlı; durum olayları RPC ile eşitlenir.
  Test: iki ayrı Godot süreci aynı makinede (127.0.0.1) baştan sona oynadı.
- Üretilmiş sentetik ses: ortam uğultusu, ayak sesi, düğme tonları (hazır ses dosyası YOK).

## YOK / GEÇİCİ
- **3B karakter modelleri ve animasyonlar YOK** (Sıla, Alp, Nuray, Haluk...). Poly Haven'da insan yok; girişsiz CC0 gerçekçi animasyonlu karakter bulunamadı.
- Oyun içi **sesli sohbet YOK**: Hat metinle; isterseniz harici sesli sohbet kullanın.
- Gerçek internet üzerinden bağlantı için port yönlendirme/VPN gerekir; yalnızca LAN/loopback test edildi.
- Raflar boş; küçük belgeler/dosyalar rafa dizilmedi; kapılar tek parça kutu geometrisi (dokulu).
- Dolap, plaka ve duvar/zemin mimarisi kutu tabanlı geometridir (PBR dokulu); esyalar gerçek modeldir.
- Godot **4.7.2** ile test edildi; 4.8 kurulu değil.
- Fare bakışı ve gerçek klavye girişleri otomatik testte simüle edilmedi (hareket ve E tuşu edildi).
---
## GÜNCELLEME — Aşama 2-6 (telefon, kamera, manken)

**Gerçekten eklenenler**
- Hikâye Hattı artık sohbet değil, **telefon görüşmesi**: sağ üstte çağrı paneli (arayan, durum, süre, "HAT PARAZİTİ" durumu, canlı 3B portre), altta altyazı (son 2 satır), konuşma sırası F ile. Satırlar yalnızca F_Diyalog §H4'ten; yeni replik yok. Alp'ın "Açıldı" ve "Çizelgeler…" satırları gerçek oyun olayına (dolap açıldı / belge okundu) bağlı.
- **Telefon (P)**: Mesajlar (C2 §5.3 mesajı, zaman damgası, "iletilmedi / yanıt yok"), Defter (Sıla, C2 satırları), **Çağrı kayıtları** (görüşme dökümü yeniden okunur).
- **Oyuncu kanalı (T)**: oyun dışı, net modda; hikâye hattından ayrı ve "oyun dışı" etiketli.
- **Dış kamera**: (1) açılış planı (kimin nerede olduğunu gösterir), (2) ahize kaldırma/Hat bağlanma planı. Letterbox, E ile atlanır, bittiğinde kontrol aynı oyuncuya döner; konum/rol/ağ bozulmaz.
- Raflar kolilar/dosya yığınlarıyla dolduruldu.

**DÜRÜST UYARILAR**
- Karakterler **geçici mankendir** (`scripts/mannequin.gd`, kapsül/küre; idle, yürüme, telefonu kulağa alma). Gerçek, rigli, gerçekçi Sıla/Alp modeli YOK; ekranda "GEÇİCİ MANKEN" etiketi görünür.
- **Seslendirme yok.** Çağrı sesi yalnızca sentetik hat tonu/parazit + altyazı.
- Birinci şahıs modeli yok (kendi bedenin görünmez).
- Ağ testi yalnızca aynı bilgisayarda (127.0.0.1) iki işlemle yapıldı; gerçek LAN/internet denenmedi. Sesli sohbet yok.
- Godot 4.7.2 ile test edildi (4.8 kurulu değil). Fare bakışı ve gerçek tuş olayları otomatik testte simüle edilmedi.

---
## GÜNCELLEME — Bölüm 9B ve 9C (Godot 4.8)

**Gerçekten eklenenler (otomatik test: 9A→9B→9C baştan sona geçti, Godot 4.8 headless)**
- **Bölüm tablosu (`STAGES`)**: 9A biter bitmez bitiş ekranında "Sonraki bulmaca →" ile 9B, sonra 9C. Menüden doğrudan 9B/9C ile de başlanır (tek bilgisayar). Ağda ev_start bölüm numarası taşır.
- **9B "Saatin Arkası"** (C2 §9B + F_Diyalog H5): hemşire istasyonu duvarı, 25 cm numaralı karo ızgarası (kapı kenarından 11. karo, tavandan 3. karo). Yıl 0: saatin arkası, kanca + pirinç anahtar "214/216". Yıl 1: yangın talimatı panosu, kanca, bant izi, kazınmış ok (aşağı). Sıla karo sayılarını seçiciyle tarif eder; Alp bir karo aşağıdaki karoyu iter, anahtarı bulur, koridordaki 214'ü açar (Oda 214: toplanmış yatak, pencerede ağaç, gevşek arka tahtalı dolap), Sıla'nın mektubunu okur. Hat metni H5'ten.
- **9C "Bir Numara, İki Kayıt"** (C2 §9C + F_Diyalog H6): Sıla personel kapısı aralığından Nuray/Barış konuşmasını dinler (metin belgeden). Alp arşiv indeks çekmecesinde SS-0417 ve SS-0471 kartlarını görür; Sıla'nın "dört-bir-yedi" sözüyle doğru kartı açar ("Bodrum, K2"). Yanlış kart = deneme sayılır. Hat metni H6'dan.
- Defter, her bölüm sonunda yeni satır alır (Telefon › Defter).
- 9A'nın çözülmüş dolabı sonraki bölümlerde Yıl 1'de açık durur; 9A nesneleri 9B/9C'de devre dışıdır.

**DÜRÜST UYARILAR**
- Yeni karakter/manken/model eklenmedi; yalnızca mevcut geçici manken ve CC0 modeller kullanıldı. Oda 214, karo duvarı, personel kapısı ve kartlar kutu/primitif geometridir.
- 9B/9C'de gündüz keşif süresi ve saat bilgisi belgede verilmediği için HUD'da "GÜNDÜZ" yazar; Hat saatleri belgeden (02.20 / 02.15).
- 9C'de "Bölüm 7 numarası" arşiv defteri arka kapağındaki bir satırla gösterilir (belge yalnızca "Alp bu numarayı biliyor" der).
- Aynı bilgisayarda tek süreçle test edildi; yeni bölümlerde iki süreçli ENet testi yapılmadı (9A için önceki test geçerli). Fare bakışı/gerçek tuş girdisi otomatik testte yok.
- Godot 4.8.stable ile içe aktarıldı ve çalıştırıldı; `project.godot` "4.7" özelliğini koruyor.


---

## GÜNCELLEME — Bölüm 10–20 ve Final (Godot 4.8)

**VAR (çalışıyor, headless otomatik testten geçti: `--autotest --autotest-all`):**
- Bölüm 10 → 20 + Final, sırayla "Sonraki →" ile açılır; menüden de doğrudan seçilebilir.
- Hikâye verisi `data/stages_more.json` (üretici betik: oturum scratchpad'i; veri elle de düzenlenebilir). Hat diyalogları (H7–H13, H-Son) `Belgeler/F_Diyalog…` metninden birebir; belge/sahne metinleri C2–C4'ten.
- Odalar `scripts/dyn.gd`: ilkel geometri (koridor, arşiv, Oda 212/214/216, mutfak, terapi odası, Başhemşire odası, idari müdür, Başhekim odası, giriş, K2, mezarlık, Final odası). Mekânlar arası geçiş **M tuşu** (hastane haritası yürüyüşü yok).
- Bulmacalar: Mine'nin İki Günü (seçim), Sessiz Melodi (4 renkli düğme, sarı-sarı-mavi-yeşil-sarı, Hat kapısı), Eksik Sayfa (seçim), Mavi Etiket (seçim), Mandal (Sıla gevşetir → Alp'ın penceresi açılır), kasa 120309 (kod girişi) + üçgen çekmece, Şafak/üç ampul.
- Hat'sız bölümler: 16, 18, 19 (belgede Hat yok). Hat sonrası devam bölümleri: 11 (K2), 17 (Haluk'la son çay).
- Final: mezarlıktan yükselen kamera → beyaz geçiş → oda (16.40, iki bardak, ağaç + su deposu penceresi, telefon yok) → Görevli/Hemşire/Alp replikleri → kararma. Açıklama kartı yok.
- Kullanıcı izniyle yalnızca Final için iki yeni geçici manken görünümü (Görevli, Hemşire) eklendi; Alp oturur.

**YOK / dürüst uyarılar:**
- Gerçek hastane haritası yürüyüşü yok; mekânlar prototip kısayolla seçilir. Kovalamaca (16.6), gizlenme, Belirti Sistemi (kamera salınımı, bulanıklık), Gerçeklik Göstergesi, fotoğraf çekme, ses filtresi uygulanmadı: ilgili sahneler belge/etkileşim olarak metinle verildi.
- Bölüm 10.1 saksı, 10.3–10.4, 13.x sahne arkası sesleri, 19.1 karşılaşmaları vb. hareketli sahne yerine etkileşim noktasındaki metin olarak oynanır.
- Alp'ın "…Üç." son sözü (20.4) isteğe bağlı ve onay beklediği için eklenmedi.
- Haluk'un dinleme/ayrıntı seçimlerinde (14.1, 17.4) anlatı sabittir; seçenek hangisi olursa olsun aynı sonuç.
- Görsel kontrol: arşiv, K2, Başhekim odası, mezarlık, Final kareleri bakıldı; tüm odalar tek tek gözle taranmadı. Odalar düz renk ilkel geometridir (PBR doku/CC0 model kullanılmadı).
- İki süreçli ENet testi yeni bölümlerde yapılmadı (olaylar `ev_dflag`/`ev_chk` ile ağa uygun yazıldı ama denenmedi). Gerçek fare/klavye ile oynanış otomatik testte yok.
- Not: Final ve ara bölümlerde yeni mannequin bakışları (Görevli, Hemşire) geçicidir.


---

## GÜNCELLEME — Çevrim içi lobi, sunucu, derleme

**VAR:**
- Sunucu listeli lobi: menüde sunucu adresi → "Sunucuya bağlan" → oda kur (karakteri kuran seçer) ya da listeden katıl. Eşleşince oyun başlar. Sunucu yalnızca oda listesi tutar ve iki oyuncu arasında olay iletir (`scripts/netrel.gd`, `--server` modu); oyun mantığı sunucuda çalışmaz.
- Eş ayrılırsa lobiye dönülür. LAN doğrudan host/katıl (sunucusuz) hâlâ menüde.
- Coolify için `Dockerfile` + `docker-compose.yml` (UDP 24680, headless Godot 4.8). Oyuncular `adres:24680` yazar; varsayılan adres `Oyun_Projesi/data/server.txt` dosyasından okunur (şu an boş → 127.0.0.1).
- Windows x64 derlemesi `export_presets.cfg` ile (`--export-release "Windows"`); derlenen exe tüm otomatik testten geçti.
- Özel GitHub deposu `bycandev/sessiz-servis`, release v1.0.0 (SessizServis-Windows.zip).

**Test edildi:** sunucu + 2 istemci ayrı süreçte, lobi → oda → 9A baştan sona (bitiş ekranı dahil).
**Test EDİLMEDİ (dürüst uyarı):** Coolify/Docker'da gerçek kurulum ve internet üzerinden bağlantı; lobi üzerinden Bölüm 10+ iki oyunculu akış (yalnızca tek süreçli otomatik test var); Docker imajı yerelde derlenmedi (Godot indirme adresi doğrulandı).
**Notlar:** exe imzasız (Windows SmartScreen uyarı verebilir). `yeni sürüm/` klasörü depoya konmadı.


---

## GÜNCELLEME — Sunucu yayında

- Coolify'da `the-other-end-of-yesterday` (Personal / production) Docker Compose ile deploy edildi; durum running. Adres: `oyun.bycan.dev:24680` (UDP, Cloudflare DNS-only A kaydı → 193.38.34.83).
- Doğrulandı: dışarıdan oyun istemcisi (`--autotest-ping --addr=oyun.bycan.dev:24680`) sunucuya bağlanıp lobiye girdi.
- Hâlâ test EDİLMEDİ: internet üzerinden iki gerçek oyuncunun oda kurup oynaması (yalnızca yerel 3 süreçli test + sunucuya bağlanma testi var); Bölüm 10+ iki oyunculu akış.
- Release: v1.0.1 (varsayılan adres oyun.bycan.dev:24680).


---

## GÜNCELLEME — v1.1.0: oyun adı ve sürüm uyarısı

- Oyun adı **Sessiz Servis** (menü başlığı, pencere adı, exe `SessizServis.exe`, release zip `SessizServis-Windows.zip`). Geçici "The Other End Of Yesterday" adı geri alındı; ana karakterler Sıla (Yıl 0) ve Alp (Yıl 1). GitHub deposu `sessiz-servis` olarak yeniden adlandırıldı.
- Sürüm uyarısı: istemci bağlanınca `c_hello(VERSION)` gönderir, sunucu kendi sürümünü (`s_version`) döner. Sunucu daha yeniyse menüde ve lobide "Yeni sürüm var" satırı + "Sürüm sayfasını aç" düğmesi çıkar. Sürümleri farklı iki oyuncu aynı odada eşleşemez (`c_join` hata döner).
- Sürüm numarası tek yerde: `scripts/main.gd` `VERSION`. Yeni sürüm çıkarırken: VERSION'ı artır → derle → release → **Coolify'da sunucuyu yeniden deploy et** (yoksa sunucu eski sürümü duyurur).
- Test edildi (yerel): yeni sürüm uyarısı, farklı sürümde eşleşme engeli, aynı sürümde 9A iki oyunculu, derlenmiş exe `AUTOTEST ALL OK`.
- Test edilmedi: uyarının ekranda görsel görünümü (headless test; yalnızca mantık doğrulandı); uyarı yalnızca sunucuya bağlanınca görünür.
