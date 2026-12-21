# Oynanış ve sistem tasarımı

## Tür ve amaç

Psikolojik gerilim ve gizem; birinci şahıs keşif, belge inceleme ve iki oyunculu iş birliği. Veyra geçmiş zaman diliminde ipuçlarını bırakır; Kael bir yıl sonrasında bunları bulup yorumlar. İletişim kurmaları hikâyenin merkezindeki telefon hattı üzerinden gerçekleşir.

## Ana oyun döngüsü

1. Mekânı keşfet ve nesneleri incele.
2. Veyra'nın zamanında gözlemle, ayrıntıyı veya bilgiyi akılda tut.
3. Hat görüşmesinde bilgiyi anlat; oyuncu kanalıyla gerekiyorsa oyun dışı iletişim kur.
4. Kael'in zamanında belge, not veya mekân üzerinden bilgiyi doğrula.
5. Bulmacayı ve görev koşullarını tamamlayarak yeni etkileşimleri aç.

Bilgi otomatik aktarılmaz; oyuncular anlatmalı ve doğrulamalıdır. Tek oyunculu test modu R ile rol değiştirebilir.

## Şu an oynanabilir dilim

Projenin güncel kapsamı `docs/DURUM.md` içinde kayıtlıdır. Mevcut dilim koridor ve arşiv mekânında geçer; iki zaman varyantı, araştırılabilir etkileşimler, üç düğmeli dolap bulmacası, belge, çağrı arayüzü ve sonuç akışı içerir. Bulmaca çözümü kodda halka, çizgi, üçgen sırasıdır. Ana oyunun 20 bölümlük senaryosu ve finali tasarım belgelerinde bulunur; tüm bölümler henüz oyuna uygulanmamıştır.

## Kontroller

| Girdi | İşlev |
|---|---|
| WASD / oklar | Hareket |
| Fare | Bakış |
| E | Etkileşim / sinematiği geçme |
| F | Hat görüşmesinde sıradaki satır |
| P | Telefon paneli |
| T | İki oyunculu oyun dışı yazışma |
| Enter | İlk aşamadan Hat aşamasına geçiş |
| Esc | Paneli kapatma veya duraklatma |
| R | Çevrim dışı modda rol değiştirme |

## Çok oyunculu roller

- Veyra: sunucu, Yıl 0
- Kael: istemci, Yıl 1
- Taşıma: Godot ENet; varsayılan UDP portu 24680
- Telefon konuşması hikâye içidir. T tuşundaki yazışma oyuncular arasındadır ve hikâyeden ayrıdır.

Ağ kurulum ayrıntıları ve sınırlar `README.md` içindedir.

## Görsel ve ses tasarımı

Gerçekçi 3B/PBR, filmik ton, SSAO ve hafif sis. Yıl 0 daha sıcak, parlak ve bakımlı; Yıl 1 daha soğuk, loş ve yıpranmıştır. Gerilim şiddet yerine ışık, ses, boşluk ve tutarsız belgelerle kurulur. Şu an sentetik ortam/arayüz sesleri kullanılır; seslendirme yoktur. Ayrıntı: `docs/GORSEL_YON.md`.
