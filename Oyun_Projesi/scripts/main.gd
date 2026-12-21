extends Node
## THE OTHER END OF YESTERDAY - Pro dilim: "Uc Dugme" (Bolum 9A).
## Iki oyunculu LAN/cevrim ici (ENet): Veyra=sunucu (Yil 0), Kael=istemci (Yil 1). Tek bilgisayar test modu: R ile rol.
## Iki ayri iletisim: (1) HIKAYE HATTI = karakterler arasi telefon gorusmesi (F tusu, ekran ustu cagri arayuzu),
## (2) OYUNCU KANALI = oyuncular arasi oyun disi yazi (T tusu). (3) Telefon (P): mesajlar, cagri kayitlari, defter.

enum Phase { MENU, FAZ1, HAT, END }

const PORT := 24680
const VERSION := "1.1.0"
const RELEASES_URL := "https://github.com/bycandev/the-other-end-of-yesterday/releases"
const SYM := {"tri": "Üçgen", "ring": "Halka", "bar": "Çizgi"}
const WORD := {"tri": "üçgen", "ring": "halka", "bar": "çizgi"}
const SYM_KEYS := ["tri", "ring", "bar"]
const PLATE := ["tri", "ring", "bar"]
const SOLUTION := ["ring", "bar", "tri"]
const POEM := "Halka bekler, çizgi izler, üçgen gider."
const NAMES := ["Veyra", "Kael"]
const EV_ALLOWED := ["ev_dflag", "ev_start", "ev_chk", "ev_hat_go", "ev_vdesc", "ev_flag", "ev_finish", "ev_pick", "ev_call_say", "ev_chat"]
const FLAG_ALLOWED := ["door_open", "doc_read", "attempts", "first_try_ok", "describe_correct", "key_found", "room_open", "letter_read", "card_open"]
const LevelScript := preload("res://scripts/level.gd")
const ManScript := preload("res://scripts/mannequin.gd")
const DynScript := preload("res://scripts/dyn.gd")
const NetScript := preload("res://scripts/netrel.gd")

# F_Diyalog H4 (Uc Dugme) — kaynak metin. "s": konusan (0 Veyra, 1 Kael). "gate": gerekli bayrak. "sp": ozel metin.
const CALL_A := [
	{"s": 0, "t": "Arşivdeydim. Akşam yemek arabası geçerken kapı açıktı."},
	{"s": 1, "t": "Ben de. Aynı saatte, bir yıl arayla."},
	{"s": 0, "t": "Demek bu düzen hiç değişmiyor."},
	{"s": 1, "t": "Hayır."},
	{"s": 0, "sp": "describe", "t": "Bir dolap var. Demir. Üstünde üç düğme."},
	{"s": 1, "t": "Orta düğme bende net. İki yanı silinmiş."},
	{"s": 0, "sp": "infer", "t": "O zaman sol, sağ."},
	{"s": 1, "t": "Orhan'ın şiiri… \"Halka bekler, çizgi izler, üçgen gider.\""},
	{"s": 0, "t": "Halka, çizgi, üçgen."},
	{"s": 1, "t": "Orta. Sağ. Sol."},
	{"s": 1, "t": "…Açıldı.", "gate": "door_open"},
	{"s": 0, "t": "İçinde ne var?"},
	{"s": 1, "t": "Çizelgeler. Veyra, perşembe ve pazartesi geceleri dikkatli ol. Servis o gün çalışıyor.", "gate": "doc_read"},
	{"s": 0, "t": "Nereden biliyorsun?"},
	{"s": 1, "t": "Okudum."},
	{"s": 0, "t": "…Teşekkür ederim.", "noise": true},
	{"s": 0, "t": "Kael? Sesin düştü."},
	{"s": 1, "t": "İyiyim."},
]

# F_Diyalog H5 (Saatin Arkasi, Bolum 9B) + C2 9B aktarim satirlari. Veyra "tiles": karo tarifi secicisi.
const CALL_B := [
	{"s": 0, "sp": "tiles", "t": "Anahtar, 11 karo içeride, tavandan 3 karo aşağıda."},
	{"s": 1, "t": "Kanca burada ama anahtar yok."},
	{"s": 0, "t": "Aysel'in her gece 04.00'te baktığı yer… belki bir karo aşağı saklıyordur."},
	{"s": 1, "t": "Anahtarı buldum.", "gate": "key_found"},
	{"s": 0, "t": "Bir karo aşağıda muydu?"},
	{"s": 1, "t": "Evet. Sen söylemiştin: Aysel'in eli saatin altına gidiyor."},
	{"s": 0, "t": "Gözlemlemek benim işim."},
	{"s": 1, "t": "Veyra… 214'ü açtım.", "gate": "room_open"},
	{"s": 0, "t": "Benim odam. Nasıl?"},
	{"s": 1, "t": "Aynı. Pencerede ağaç var."},
	{"s": 0, "t": "Selam söyle."},
	{"s": 1, "t": "Söyledim."},
	{"s": 0, "t": "Cevap verdi mi?"},
	{"s": 1, "t": "Dinledi."},
	{"s": 0, "t": "…O hep dinler."},
	{"s": 1, "t": "Veyra, dolabın arkasında bir şey buldum.", "gate": "letter_read"},
	{"s": 0, "t": "Bir… not mu?"},
	{"s": 1, "t": "Evet."},
	{"s": 0, "t": "Henüz yazmadım. Ya da… yazmış gibi hatırlıyorum. Hangisi? Kael, ben… bir şey hissediyorum. Birinin bunlara ihtiyacı olabilir."},
	{"s": 1, "t": "Evet. Biri ihtiyaç duydu."},
	{"s": 0, "t": "Kim?"},
	{"s": 1, "t": "Ben.", "noise": true},
	{"s": 0, "t": "Kael… Şu an ağlıyor musun?"},
	{"s": 1, "t": "Hayır."},
	{"s": 0, "t": "Yalan söyledin."},
	{"s": 1, "t": "Hayır… biraz."},
]

# F_Diyalog H6 (Bir Numara, Iki Kayit, Bolum 9C).
const CALL_C := [
	{"s": 0, "t": "\"Sıfır, dört, bir, yedi.\" Sıfır-dört-bir-yedi dediler."},
	{"s": 1, "t": "İki kart var: 0417 ve 0471."},
	{"s": 0, "t": "Dört-bir-yedi. Kesin."},
	{"s": 1, "t": "O zaman SS-0417.", "gate": "card_open"},
	{"s": 1, "t": "\"V-2144/K — KAPATILDI — SS-0417'ye devredildi — Bodrum, K2.\""},
	{"s": 0, "t": "\"Kapatılacak\" ne demek, Kael?"},
	{"s": 1, "t": "Bir… dosya kapatma işlemi. Arşiv terimi."},
	{"s": 0, "t": "Beni korkutuyor."},
	{"s": 1, "t": "Biliyorum. Ben de senin yanındayım. Her zaman."},
]

const LETTER := "Bunu okuyan kişi kimse, beni tanımıyor olabilirsin. Ama ben seni tanımıyorum diye bunu yazmaktan vazgeçmedim.\n\nBurada kayıtlar değişiyor. İnsanlar kayboluyor. Kimse sormuyor.\nBen sormaya başladım. Eğer sorularım yarım kalırsa… sen devam et.\n\nKael'e söyle, 'kırmızı çay' dedi. O anlar.\n\n— V.\n\n(Kael'in nefesi buğulanıyor.)"
const LISTEN_TEXT := "Nuray: …\"V-iki-bir-dört-dört\"ü kapatın. SS'ye devredilecek.\nBarış: Sıfır… dört… bir yedi. Doğru mu?\nNuray: Doğru. Başka numara karışmasın.\nBarış: (sesi kısık) …Bu bir kız, değil mi?\nNuray: Barış.\nBarış: Tamam.\n\nVeyra'nın net duyduğu: \"SS\" · \"sıfır-dört-bir-yedi\" · \"kapatılacak\". Kimin dosyası olduğunu \"iki-bir-dört-dört\"den çıkarıyor; kendi numarası olduğunu hâlâ kesin bilmiyor."

# Bolum tablosu: gorevler (rol basina [anahtar, etiket]), Hat saati, ipuclari, test girdileri.
const STAGES_BASE := [
	{
		"id": "9A", "title": "Bölüm 9A — \"Üç Düğme\"", "day": "19.00", "hat": "02.15",
		"tasks": [
			[["label", "Dolabın etiketini incele"], ["plate", "Düğme plakasını incele"]],
			[["label", "Dolabın etiketini incele"], ["plate", "Düğme plakasını incele"], ["note", "Bir ipucu bul (arşivdeki masa)"]],
		],
		"intro": ["Faz 1'de iletişim yok: koridordan arşive yürü, dolabı incele.", "Faz 1'de iletişim yok: koridordan arşive yürü, dolabı ve masayı incele."],
		"gates": {10: "Dolabın düğmelerine sırayla bas (E).", 12: "Dolaptaki çizelgeyi oku (E)."},
		"defter": "Perşembe ve pazartesi geceleri servis çalışıyor.",
		"defter_log": "19 Kasım — Perşembe ve pazartesi geceleri servis çalışıyor. Mine — 17 Eylül — △. Defne — 29 Ekim (Perşembe) — △.",
		"end": "Kael dolabı açtı ve çizelgeyi okudu. Veyra'nın Defter'ine yeni bir satır girdi: perşembe ve pazartesi geceleri servis çalışıyor.\nKael son satırı da gördü ama söyleyemedi. Artık bir sırrı taşıyor.",
		"auto_faz1": [["label", "btn_1"], ["label", "btn_1", "note"]],
		"auto_gate": {"door_open": ["btn_1", "btn_2", "btn_0"], "doc_read": ["doc"]},
	},
	{
		"id": "9B", "title": "Bölüm 9B — \"Saatin Arkası\"", "day": "GÜNDÜZ", "hat": "02.20",
		"tasks": [
			[["clock", "Hemşire istasyonundaki saatin arkasına bak"], ["tiles", "Duvardaki karoları say"]],
			[["clock", "Duvardaki panonun arkasına bak"], ["tiles", "Duvardaki karoları say"]],
		],
		"intro": ["24 Kasım. Hemşire istasyonunun duvarına bak: saatin arkasını incele, karoları say.", "24 Kasım. Aynı duvar, bir yıl sonra: panoyu incele, karoları say."],
		"gates": {3: "Kancanın bir karo altındaki karoyu it (E).", 7: "Anahtarla koridordaki 214 kapısını aç (E).", 15: "Dolabın arka tahtasını çek (E)."},
		"defter": "Kael 214'ü açtı. Dolabın arkasında bir not varmış. (Henüz yazmadım. Ya da yazmış gibi hatırlıyorum.)",
		"defter_log": "24 Kasım — Hemşire istasyonu: saatin arkasında kanca, pirinç anahtar \"214/216\" (kapıdan 11 karo, tavandan 3 karo). Aysel 04.00'te saati kontrol ediyor. Kael 214'ü açtı; dolabın arkasında not.",
		"end": "Kael, kancanın bir karo altındaki gizli boşlukta anahtarı buldu ve 214'ü açtı. Dolabın arka tahtasının ardında Veyra'nın mektubu vardı.\nİlk \"belirti\" duygusaldı: Kael'in nefesi buğulandı.",
		"auto_faz1": [["clock", "tiles"], ["clock", "tiles"]],
		"auto_gate": {"key_found": ["tile_below"], "room_open": ["door214"], "letter_read": ["back_panel", "door214_out"]},
	},
	{
		"id": "9C", "title": "Bölüm 9C — \"Bir Numara, İki Kayıt\"", "day": "GÜNDÜZ", "hat": "02.15",
		"tasks": [
			[["listen", "Personel kapısının aralığından dinle"]],
			[["drawer", "Arşivdeki indeks çekmecesini incele"], ["num", "Dosya numarasını hatırla (arşiv defteri)"]],
		],
		"intro": ["29 Kasım. Koridorda personel kapısının aralığından konuşma sesi geliyor: dinle.", "29 Kasım. Arşivdeki indeks çekmecesine ve giriş defterine bak."],
		"gates": {3: "Doğru indeks kartını aç (E)."},
		"defter": "SS-0417. \"Kapatılacak.\" V-2144/K bir yere devredilecek.",
		"defter_log": "29 Kasım — Nuray ve Barış: \"V-2144\"ü kapatın, SS'ye devredilecek. SS-0417. \"Kapatılacak\".",
		"end": "Kael doğru kartı açtı: \"V-2144/K — KAPATILDI — SS-0417'ye devredildi — Bodrum, K2.\" \"Bodrum, K2\" artık Bölüm 11'in anahtar bilgisi.\nVeyra \"kapatılacak\" sözünden ürktü. Kael ona yalnızca bir arşiv terimi dedi.",
		"auto_faz1": [["listen"], ["drawer", "binder"]],
		"auto_gate": {"card_open": ["card_0471", "card_0417"]},
	},
]

var STAGES: Array = []
var netn: Node
var relay: bool = false
var partner: bool = false
var in_room: bool = false
var lobby_panel: Control
var lobby_status: Label
var lobby_box: VBoxContainer
var room_edit: LineEdit
var role_opt: OptionButton
var server_edit: LineEdit
var lobby_leave_btn: Button
var lobby_rooms: Array = []
var dyn: Node3D
var dflags: Dictionary = {}
var dseq: Dictionary = {}
var post: bool = false
var locs_panel: Control
var locs_box: VBoxContainer
var choice_panel: Control
var choice_title: Label
var choice_q: Label
var choice_box: VBoxContainer
var choice_edit: LineEdit
var menu_pick: OptionButton
var stage: int = 0
var CALL: Array = CALL_A
var key_found: bool = false
var room_open: bool = false
var letter_read: bool = false
var card_open: bool = false
var revealed: Array = [false, false]
var defter: Array = []
var next_btn: Button
var picker2_panel: Control
var p2_obs: Array = []

var phase: int = Phase.MENU
var role: int = 0
var net: bool = false
var modal: String = "menu"
var shots_dir: String = ""
var run_id: int = 0

var saved_pos: Array = [Vector3(0, 0.02, 9.5), Vector3(0, 0.02, 9.5)]
var saved_yaw: Array = [0.0, 0.0]
var saved_pitch: Array = [0.0, 0.0]
var chk: Array = []
var v_desc: Array = []
var door_open: bool = false
var doc_read: bool = false
var seq: Array = []
var attempts: int = 0
var first_try_ok: bool = false
var describe_correct: bool = false
var t_start: float = 0.0

# telefon gorusmesi
var picked: Array = [false, false]
var call_state: String = "idle"   # idle, waiting, connected, ended
var call_idx: int = 0
var call_log: Array = []
var call_t0: float = 0.0
var noise_until: float = 0.0
var sub_until: float = 0.0
var chat_log: Array = []
var phone_tab: String = "msg"
var in_cine: bool = false

var level: Node3D
var player: CharacterBody3D
var cam_ext: Camera3D
var mans: Array = []
var portrait_man: Node3D
var sfx: AudioStreamPlayer
var amb: AudioStreamPlayer
var stepper: AudioStreamPlayer
var tones: Dictionary = {}
var peer: ENetMultiplayerPeer

var ui: CanvasLayer
var hud_root: Control
var obj_label: Label
var role_label: Label
var toast_label: Label
var prompt_label: Label
var channel_label: Label
var menu_panel: Control
var menu_status: Label
var update_rows: Array = []   # menü + lobi uyarı satırları (HBox)
var update_text: Array = []   # her satırdaki Label
var ip_edit: LineEdit
var doc_panel: Control
var doc_title: Label
var doc_body: Label
var pause_panel: Control
var end_panel: Control
var end_body: Label
var trans_panel: Control
var trans_label: Label
var flash: ColorRect
var call_panel: Control
var call_title: Label
var call_status: Label
var call_names: Label
var portrait_vp: SubViewport
var sub_label: RichTextLabel
var phone_panel: Control
var phone_tabs: HBoxContainer
var phone_body: RichTextLabel
var chat_panel: Control
var chat_body: RichTextLabel
var chat_edit: LineEdit
var picker_panel: Control
var picker_obs: Array = []
var bars: Array = []
var cine_mark: Label
var toast_id: int = 0


func _load_more() -> Array:
	var out: Array = []
	var f := FileAccess.open("res://data/stages_more.json", FileAccess.READ)
	if f == null:
		push_error("data/stages_more.json yok")
		return out
	var arr = JSON.parse_string(f.get_as_text())
	if arr is Array:
		for d in arr:
			d["dyn"] = true
			var g := {}
			for k in d.get("gates", {}):
				g[int(k)] = d["gates"][k]
			d["gates"] = g
			out.append(d)
	return out


func _is_dyn() -> bool:
	return bool(STAGES[stage].get("dyn", false))


func _ready() -> void:
	STAGES = STAGES_BASE.duplicate()
	STAGES.append_array(_load_more())
	netn = NetScript.new()
	netn.name = "Net"
	netn.main = self
	add_child(netn)
	if "--server" in OS.get_cmdline_user_args():
		_run_server()
		return
	get_tree().set_auto_accept_quit(false)
	_setup_inputs()
	level = LevelScript.new()
	add_child(level)
	level.build()
	dyn = DynScript.new()
	level.add_child(dyn)
	dyn.build()
	player = CharacterBody3D.new()
	player.set_script(load("res://scripts/player.gd"))
	player.position = saved_pos[0]
	level.add_child(player)
	player.stepped.connect(_on_step)
	cam_ext = Camera3D.new()
	cam_ext.fov = 55.0
	level.add_child(cam_ext)
	for r in range(2):
		var m: Node3D = ManScript.new()
		level.add_child(m)
		m.setup(r)
		m.visible = false
		mans.append(m)
	sfx = AudioStreamPlayer.new()
	add_child(sfx)
	amb = AudioStreamPlayer.new()
	amb.volume_db = -16.0
	add_child(amb)
	stepper = AudioStreamPlayer.new()
	stepper.volume_db = -10.0
	add_child(stepper)
	_make_audio()
	level.apply_variant(false, false)
	_build_ui()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--shots="):
			shots_dir = a.substr(8)
	_set_modal("menu")
	var args := OS.get_cmdline_user_args()
	if "--autotest" in args:
		_autotest()
	elif "--autotest-ping" in args:
		_autotest_ping()
	elif "--autotest-shots2" in args:
		_autotest_shots2()
	elif "--autotest-shots" in args:
		_autotest_shots()
	elif "--autotest-host" in args:
		_autotest_net(true)
	elif "--autotest-client" in args:
		_autotest_net(false)


# ------------------------------------------------------------ girdi
func _setup_inputs() -> void:
	var map := {
		"move_forward": [KEY_W, KEY_UP],
		"move_back": [KEY_S, KEY_DOWN],
		"move_left": [KEY_A, KEY_LEFT],
		"move_right": [KEY_D, KEY_RIGHT],
	}
	for action in map:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		for k in map[action]:
			var ev := InputEventKey.new()
			ev.physical_keycode = k
			InputMap.action_add_event(action, ev)


func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and not event.echo):
		return
	var k: int = event.keycode
	if in_cine:
		if k == KEY_E or k == KEY_SPACE or k == KEY_ENTER:
			in_cine = false
		return
	if k == KEY_ESCAPE:
		_on_escape()
		return
	if modal != "":
		return
	if phase == Phase.FAZ1 or phase == Phase.HAT:
		if k == KEY_E:
			_try_interact()
		elif k == KEY_F:
			_press_f()
		elif k == KEY_P:
			_open_phone()
		elif k == KEY_T and net:
			_set_modal("chat")
			chat_edit.grab_focus()
		elif k == KEY_R and not net:
			_switch_role()
		elif k == KEY_M and _is_dyn() and not in_cine:
			_open_locs()
		elif (k == KEY_ENTER or k == KEY_KP_ENTER) and (phase == Phase.FAZ1 or (phase == Phase.HAT and post)):
			_try_start_hat()


func _on_escape() -> void:
	if modal in ["phone", "chat", "doc", "pause", "picker", "picker2", "locs", "choice"]:
		_set_modal("")
	elif modal == "" and (phase == Phase.FAZ1 or phase == Phase.HAT):
		_set_modal("pause")


func _set_modal(m: String) -> void:
	modal = m
	menu_panel.visible = (m == "menu")
	phone_panel.visible = (m == "phone")
	chat_panel.visible = (m == "chat")
	doc_panel.visible = (m == "doc")
	pause_panel.visible = (m == "pause")
	end_panel.visible = (m == "end")
	trans_panel.visible = (m == "trans")
	picker_panel.visible = (m == "picker")
	picker2_panel.visible = (m == "picker2")
	locs_panel.visible = (m == "locs")
	lobby_panel.visible = (m == "lobby")
	choice_panel.visible = (m == "choice")
	if m == "phone":
		_render_phone()
	if m == "chat":
		_render_chat()
	_update_mouse()


func _update_mouse() -> void:
	var playing: bool = (phase == Phase.FAZ1 or phase == Phase.HAT) and modal == "" and not in_cine
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if playing else Input.MOUSE_MODE_VISIBLE
	player.active = playing
	hud_root.visible = (phase == Phase.FAZ1 or phase == Phase.HAT) and not in_cine
	_update_hud()


# ------------------------------------------------------------ ag (ENet)
func _has_partner() -> bool:
	if relay:
		return partner
	return multiplayer.multiplayer_peer != null and multiplayer.get_peers().size() > 0


func _net_do(fn: String, args: Array) -> void:
	call(fn, args)
	if net and multiplayer.multiplayer_peer != null and _has_partner():
		if relay:
			netn.c_relay.rpc_id(1, fn, args)
		else:
			_remote_do.rpc(fn, args)


@rpc("any_peer", "call_remote", "reliable")
func _remote_do(fn: String, args: Array) -> void:
	if fn in EV_ALLOWED:
		call(fn, args)


func _local_ips() -> String:
	var out: Array = []
	for a in IP.get_local_addresses():
		if a.count(".") == 3 and not a.begins_with("127.") and not a.begins_with("169.254."):
			out.append(a)
	return ", ".join(out)


func _host() -> void:
	peer = ENetMultiplayerPeer.new()
	if peer.create_server(PORT, 1) != OK:
		menu_status.text = "Sunucu kurulamadı (port %d meşgul olabilir)." % PORT
		return
	multiplayer.multiplayer_peer = peer
	net = true
	role = 0
	if not multiplayer.peer_connected.is_connected(_on_peer_connected):
		multiplayer.peer_connected.connect(_on_peer_connected)
		multiplayer.peer_disconnected.connect(_on_peer_lost)
	menu_status.text = "VEYRA olarak bekleniyor. Kael bu adrese katılsın: %s  (port %d)" % [_local_ips(), PORT]


func _join(ip: String) -> void:
	peer = ENetMultiplayerPeer.new()
	if peer.create_client(ip, PORT) != OK:
		menu_status.text = "Bağlantı başlatılamadı."
		return
	multiplayer.multiplayer_peer = peer
	net = true
	role = 1
	if not multiplayer.connection_failed.is_connected(_on_conn_failed):
		multiplayer.connection_failed.connect(_on_conn_failed)
		multiplayer.server_disconnected.connect(_on_server_lost)
	menu_status.text = "KAEL olarak %s adresine bağlanılıyor…" % ip


# ------------------------------------------------------------ sunucu / lobi
func _saved_server() -> String:
	var cf := ConfigFile.new()
	if cf.load("user://settings.cfg") == OK:
		return String(cf.get_value("net", "server", "127.0.0.1"))
	var f := FileAccess.open("res://data/server.txt", FileAccess.READ)
	if f != null:
		var t := f.get_as_text().strip_edges()
		if t != "":
			return t
	return "127.0.0.1"


func _run_server() -> void:
	var port := PORT
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--port="):
			port = int(a.substr(7))
	var envp := OS.get_environment("GAME_PORT")
	if envp != "":
		port = int(envp)
	peer = ENetMultiplayerPeer.new()
	var err := peer.create_server(port, 64)
	if err != OK:
		push_error("Sunucu kurulamadi, port %d: %d" % [port, err])
		get_tree().quit(1)
		return
	multiplayer.multiplayer_peer = peer
	netn.setup_server()
	print("SUNUCU HAZIR udp/", port, " (lobi + aktarma)")


func _connect_server(addr: String) -> void:
	var host := addr
	var port := PORT
	if ":" in addr:
		host = addr.get_slice(":", 0)
		port = int(addr.get_slice(":", 1))
	if host == "":
		menu_status.text = "Sunucu adresi boş."
		return
	_close_net()
	peer = ENetMultiplayerPeer.new()
	if peer.create_client(host, port) != OK:
		menu_status.text = "Bağlantı başlatılamadı."
		return
	multiplayer.multiplayer_peer = peer
	menu_status.text = "%s:%d sunucusuna bağlanılıyor…" % [host, port]
	if not multiplayer.connected_to_server.is_connected(_on_srv_connected):
		multiplayer.connected_to_server.connect(_on_srv_connected)
		multiplayer.connection_failed.connect(_on_conn_failed)
		multiplayer.server_disconnected.connect(_on_server_lost)
	var cf := ConfigFile.new()
	cf.set_value("net", "server", addr)
	cf.save("user://settings.cfg")


func _on_srv_connected() -> void:
	relay = true
	partner = false
	in_room = false
	lobby_status.text = "Sunucuya bağlandın. Bir oda kur ya da listeden katıl."
	lobby_leave_btn.visible = false
	_set_modal("lobby")
	_lobby_refresh()
	netn.c_hello.rpc_id(1, VERSION)


func _update_row() -> HBoxContainer:
	var r := HBoxContainer.new()
	r.add_theme_constant_override("separation", 10)
	var l := _lab("", 17, Color(1, 0.8, 0.3), 650.0)
	r.add_child(l)
	r.add_child(_btn("Sürüm sayfasını aç", func(): OS.shell_open(RELEASES_URL), 220))
	r.visible = false
	update_rows.append(r)
	update_text.append(l)
	return r


func _ver_newer(a: String, b: String) -> bool:
	var pa := a.split(".")
	var pb := b.split(".")
	for i in range(maxi(pa.size(), pb.size())):
		var x := int(pa[i]) if i < pa.size() else 0
		var y := int(pb[i]) if i < pb.size() else 0
		if x != y:
			return x > y
	return false


func _on_server_version(latest: String) -> void:
	var newer := _ver_newer(latest, VERSION)
	for i in range(update_rows.size()):
		update_rows[i].visible = newer
		update_text[i].text = "Yeni sürüm var: v%s (sende v%s). Güncellemeden aynı sürümdeki biriyle eşleşemezsin." % [latest, VERSION]
	print("SURUM sunucu=", latest, " bende=", VERSION, " guncelleme_var=", newer)


func _lobby_refresh() -> void:
	if relay and multiplayer.multiplayer_peer != null:
		netn.c_list.rpc_id(1)


func _lobby_create() -> void:
	if in_room:
		return
	netn.c_create.rpc_id(1, room_edit.text, role_opt.selected)


func _lobby_leave_room() -> void:
	netn.c_leave.rpc_id(1)
	in_room = false
	lobby_leave_btn.visible = false
	lobby_status.text = "Odadan çıktın."
	_lobby_update(lobby_rooms)


func _lobby_created() -> void:
	in_room = true
	lobby_leave_btn.visible = true
	lobby_status.text = "Oda kuruldu (%s). Eşin listeden katılınca oyun başlar…" % NAMES[role_opt.selected]
	_lobby_update(lobby_rooms)


func _lobby_update(list: Array) -> void:
	lobby_rooms = list
	if lobby_box == null:
		return
	for c in lobby_box.get_children():
		c.queue_free()
	if in_room:
		return
	if list.is_empty():
		lobby_box.add_child(_lab("Açık oda yok. Bir oda kur, arkadaşın listeden katılsın.", 16, Color(0.7, 0.7, 0.7), 850.0))
	for r in list:
		var rid := int(r["id"])
		var mine := 1 - int(r["role"])
		lobby_box.add_child(_btn("%s — kuran %s · sen %s olursun · KATIL" % [r["name"], NAMES[int(r["role"])], NAMES[mine]], func(): _lobby_join(rid), 840))


func _lobby_join(rid: int) -> void:
	netn.c_join.rpc_id(1, rid)


func _lobby_error(msg: String) -> void:
	lobby_status.text = msg


func _on_paired(r: int, creator: bool) -> void:
	partner = true
	net = true
	relay = true
	role = r
	in_room = false
	_set_modal("")
	if creator:
		_net_do("ev_start", [0])


func _on_partner_left() -> void:
	partner = false
	net = false
	in_room = false
	_to_menu("", true)
	lobby_status.text = "Eş oyuncu odadan ayrıldı. Yeni bir oda kur ya da katıl."
	lobby_leave_btn.visible = false
	_set_modal("lobby")
	_lobby_refresh()


func _on_peer_connected(_id: int) -> void:
	if multiplayer.is_server():
		_net_do("ev_start", [0])


func _on_peer_lost(_id: int) -> void:
	_toast("Eş oyuncunun bağlantısı koptu.", 6.0)


func _on_conn_failed() -> void:
	menu_status.text = "Bağlantı kurulamadı. IP ve güvenlik duvarı iznini kontrol edin."
	net = false


func _on_server_lost() -> void:
	_to_menu("Sunucu ile bağlantı koptu. Ana menüye dönüldü.")


func _close_net() -> void:
	if peer != null:
		peer.close()
	multiplayer.multiplayer_peer = null
	peer = null
	net = false
	relay = false
	partner = false
	in_room = false


func _quit_game() -> void:
	_close_net()
	get_tree().quit()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		_quit_game()


func _end_continue() -> void:
	# Bitis ekranindan oyuna donus (serbest gezinme); Esc duraklatma menusu acar.
	phase = Phase.HAT
	_set_modal("")


func _to_menu(status: String = "", keep_net: bool = false) -> void:
	run_id += 1
	if not keep_net:
		_close_net()
	phase = Phase.MENU
	in_cine = false
	for b in bars:
		b.visible = false
	cine_mark.visible = false
	for m in mans:
		m.visible = false
	call_state = "idle"
	call_idx = 0
	call_log = []
	sub_label.text = ""
	call_panel.visible = false
	toast_label.text = ""
	level.apply_variant(false, false)
	player.cam.make_current()
	menu_status.text = status
	_set_modal("menu")


# ------------------------------------------------------------ ses (uretilmis, sentetik)
func _make_audio() -> void:
	for t in [["l", 330.0, 0.18], ["m", 440.0, 0.18], ["r", 523.0, 0.18], ["ok", 660.0, 0.6], ["no", 110.0, 0.4], ["ring", 700.0, 0.5]]:
		tones[t[0]] = _tone(t[1], t[2])
	tones["step"] = _noise(0.09, 14000.0)
	tones["static"] = _noise(1.2, 9000.0)
	tones["ringing"] = _ringing()
	tones["hum0"] = _hum(50.0, 100.0, 0.0)
	tones["hum1"] = _hum(50.0, 120.0, 0.35)
	tones["line"] = _hum(400.0, 440.0, 0.12)


func _tone(freq: float, dur: float) -> AudioStreamWAV:
	var rate := 22050
	var n := int(rate * dur)
	var data := PackedByteArray()
	data.resize(n * 2)
	for i in range(n):
		var e := 1.0 - float(i) / float(n)
		data.encode_s16(i * 2, int(sin(TAU * freq * float(i) / float(rate)) * 8000.0 * e))
	return _wav(data, rate)


func _ringing() -> AudioStreamWAV:
	var rate := 22050
	var n := int(rate * 2.0)
	var data := PackedByteArray()
	data.resize(n * 2)
	for i in range(n):
		var t := float(i) / float(rate)
		var on := (t < 0.4) or (t > 0.6 and t < 1.0)
		var v := 0.0
		if on:
			v = (sin(TAU * 425.0 * t) + sin(TAU * 25.0 * t) * 0.3) * 7000.0
		data.encode_s16(i * 2, int(v))
	return _wav(data, rate)


func _noise(dur: float, amp: float) -> AudioStreamWAV:
	var rate := 22050
	var n := int(rate * dur)
	var data := PackedByteArray()
	data.resize(n * 2)
	var last := 0.0
	for i in range(n):
		var e := pow(1.0 - float(i) / float(n), 2.0) if dur < 0.5 else 1.0
		last = last * 0.82 + randf_range(-1.0, 1.0) * 0.18
		data.encode_s16(i * 2, int(last * amp * e))
	return _wav(data, rate)


func _hum(f1: float, f2: float, noise_amt: float) -> AudioStreamWAV:
	var rate := 22050
	var n := rate * 2
	var data := PackedByteArray()
	data.resize(n * 2)
	var last := 0.0
	for i in range(n):
		var t := float(i) / float(rate)
		last = last * 0.9 + randf_range(-1.0, 1.0) * 0.1
		var v := sin(TAU * f1 * t) * 0.5 + sin(TAU * f2 * t) * 0.3 + last * noise_amt
		data.encode_s16(i * 2, int(v * 4500.0))
	var s := _wav(data, rate)
	s.loop_mode = AudioStreamWAV.LOOP_FORWARD
	s.loop_begin = 0
	s.loop_end = n
	return s


func _wav(data: PackedByteArray, rate: int) -> AudioStreamWAV:
	var s := AudioStreamWAV.new()
	s.format = AudioStreamWAV.FORMAT_16_BITS
	s.mix_rate = rate
	s.stereo = false
	s.data = data
	return s


func _beep(key: String) -> void:
	if tones.has(key):
		sfx.stream = tones[key]
		sfx.play()


func _on_step() -> void:
	stepper.stream = tones["step"]
	stepper.pitch_scale = randf_range(0.85, 1.15)
	stepper.play()


func _set_ambience() -> void:
	amb.stream = tones["hum1" if role == 1 else "hum0"]
	amb.play()


# ------------------------------------------------------------ arayuz
func _lab(text: String, size: int = 18, col: Color = Color.WHITE, width: float = 0.0) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	if width > 0.0:
		l.custom_minimum_size.x = width
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


func _btn(text: String, cb: Callable, width: float = 0.0) -> Button:
	var b := Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_size_override("font_size", 18)
	if width > 0.0:
		b.custom_minimum_size.x = width
	b.pressed.connect(cb)
	return b


func _style(bg: Color, border: Color, pad: int = 18) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(4)
	sb.content_margin_left = pad + 4
	sb.content_margin_right = pad + 4
	sb.content_margin_top = pad
	sb.content_margin_bottom = pad
	return sb


func _panel(w: float, parent: Node) -> VBoxContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", _style(Color(0.04, 0.04, 0.06, 0.93), Color(0.62, 0.55, 0.38)))
	p.custom_minimum_size.x = w
	var cc := CenterContainer.new()
	cc.set_anchors_preset(Control.PRESET_FULL_RECT)
	cc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(cc)
	cc.add_child(p)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	p.add_child(v)
	return v


func _root_of(v: Node) -> Control:
	return v.get_parent().get_parent() as Control


func _build_ui() -> void:
	ui = CanvasLayer.new()
	ui.layer = 10
	add_child(ui)

	hud_root = Control.new()
	hud_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	hud_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.add_child(hud_root)
	var cc := CenterContainer.new()
	cc.set_anchors_preset(Control.PRESET_FULL_RECT)
	cc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(cc)
	cc.add_child(_lab("•", 22, Color(1, 1, 1, 0.75)))
	var mg := MarginContainer.new()
	mg.set_anchors_preset(Control.PRESET_FULL_RECT)
	mg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for s in ["left", "right", "top", "bottom"]:
		mg.add_theme_constant_override("margin_" + s, 16)
	hud_root.add_child(mg)
	var vb := VBoxContainer.new()
	vb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mg.add_child(vb)
	var top := HBoxContainer.new()
	top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	vb.add_child(top)
	var op := PanelContainer.new()
	op.add_theme_stylebox_override("panel", _style(Color(0, 0, 0, 0.55), Color(0, 0, 0, 0), 8))
	op.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(op)
	obj_label = _lab("", 17, Color(0.95, 0.92, 0.8), 440.0)
	op.add_child(obj_label)
	var sp := Control.new()
	sp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sp.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(sp)
	role_label = _lab("", 20, Color(1, 0.85, 0.5))
	top.add_child(role_label)
	var sp2 := Control.new()
	sp2.size_flags_vertical = Control.SIZE_EXPAND_FILL
	sp2.mouse_filter = Control.MOUSE_FILTER_IGNORE
	vb.add_child(sp2)
	toast_label = _lab("", 21, Color(1, 1, 0.85), 1000.0)
	toast_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(toast_label)
	sub_label = RichTextLabel.new()
	sub_label.bbcode_enabled = true
	sub_label.fit_content = true
	sub_label.scroll_active = false
	sub_label.custom_minimum_size = Vector2(1000, 0)
	sub_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sub_label.add_theme_font_size_override("normal_font_size", 22)
	sub_label.add_theme_font_size_override("bold_font_size", 22)
	sub_label.add_theme_font_size_override("italics_font_size", 22)
	vb.add_child(sub_label)
	prompt_label = _lab("", 22, Color(1, 0.9, 0.4), 1000.0)
	prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(prompt_label)
	channel_label = _lab("", 14, Color(1, 1, 1, 0.6), 1240.0)
	channel_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(channel_label)

	# telefon gorusmesi arayuzu (sag ust, oynanisi kapatmaz)
	call_panel = PanelContainer.new()
	(call_panel as PanelContainer).add_theme_stylebox_override("panel", _style(Color(0.02, 0.05, 0.05, 0.88), Color(0.3, 0.75, 0.6), 10))
	call_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(call_panel)
	call_panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	call_panel.offset_left = -360
	call_panel.offset_top = 60
	call_panel.offset_right = -16
	var ch := HBoxContainer.new()
	ch.add_theme_constant_override("separation", 12)
	call_panel.add_child(ch)
	var svc := SubViewportContainer.new()
	svc.custom_minimum_size = Vector2(110, 150)
	svc.stretch = true
	ch.add_child(svc)
	portrait_vp = SubViewport.new()
	portrait_vp.own_world_3d = true
	portrait_vp.size = Vector2i(110, 150)
	portrait_vp.transparent_bg = false
	svc.add_child(portrait_vp)
	var pcam := Camera3D.new()
	pcam.position = Vector3(0, 1.58, -0.85)
	pcam.rotation_degrees.y = 180
	pcam.fov = 38
	portrait_vp.add_child(pcam)
	var pl := DirectionalLight3D.new()
	pl.rotation_degrees = Vector3(-30, 200, 0)
	portrait_vp.add_child(pl)
	var penv := WorldEnvironment.new()
	var pe := Environment.new()
	pe.background_mode = Environment.BG_COLOR
	pe.background_color = Color(0.03, 0.06, 0.06)
	pe.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	pe.ambient_light_color = Color(0.4, 0.45, 0.5)
	penv.environment = pe
	portrait_vp.add_child(penv)
	var cv := VBoxContainer.new()
	ch.add_child(cv)
	call_title = _lab("☎ HİKÂYE HATTI", 15, Color(0.45, 0.95, 0.75))
	cv.add_child(call_title)
	call_names = _lab("", 19, Color.WHITE, 200.0)
	cv.add_child(call_names)
	call_status = _lab("", 15, Color(0.8, 0.85, 0.85), 200.0)
	cv.add_child(call_status)
	cv.add_child(_lab("(karakterler arası telefon; oyuncu kanalı değildir)", 12, Color(0.6, 0.7, 0.7), 200.0))
	call_panel.visible = false

	# menu
	var m := _panel(880, ui)
	menu_panel = _root_of(m)
	m.add_child(_lab("THE OTHER END OF YESTERDAY", 40, Color(0.95, 0.85, 0.55)))
	m.add_child(_update_row())
	m.add_child(_lab("v" + VERSION + "  ·  Bölüm 9–20 + Final (9A–9C tam; Bölüm 10–Final mekân-seçmeli prototip)", 17, Color(0.8, 0.8, 0.8)))
	m.add_child(_lab("Veyra geçmişte (Yıl 0), Kael bir yıl sonra (Yıl 1) aynı hastanededir. Aralarında yalnızca gece açılan bir telefon hattı var. Her bulmacada gündüz kendi zamanında keşfedersiniz, gece Hat'ta birbirinize tarif edersiniz. Bulmacalar sırayla açılır: 9A bitince 9B, sonra 9C.", 18, Color.WHITE, 830.0))
	m.add_child(_lab("İKİ OYUNCU (LAN/çevrim içi): Biriniz VEYRA olarak oyun kurar, diğeri KAEL olarak IP ile katılır. Her oyuncu kendi zamanını görür. Karakterler Hat'ta (F ile konuşma satırı seçilir) telefonla konuşur; oyuncular arası ayrı yazı kanalı T tuşundadır.", 16, Color(0.9, 0.85, 0.6), 830.0))
	m.add_child(_lab("ÇEVRİM İÇİ (sunucu listesi): sunucuya bağlan, oda kur ya da listeden bir odaya katıl. Karakterini oda kuran seçer.", 16, Color(0.7, 0.95, 0.8), 830.0))
	var srow := HBoxContainer.new()
	srow.add_theme_constant_override("separation", 10)
	server_edit = LineEdit.new()
	server_edit.text = _saved_server()
	server_edit.custom_minimum_size.x = 420
	server_edit.add_theme_font_size_override("font_size", 18)
	srow.add_child(server_edit)
	srow.add_child(_btn("Sunucuya bağlan (lobi)", func(): _connect_server(server_edit.text.strip_edges()), 380))
	m.add_child(srow)
	m.add_child(_lab("Doğrudan LAN (sunucusuz):", 14, Color(0.7, 0.7, 0.7), 830.0))
	m.add_child(_btn("Oyun kur (VEYRA olarak) — eşi bekle", func(): _host(), 830))
	var row := HBoxContainer.new()
	ip_edit = LineEdit.new()
	ip_edit.text = "127.0.0.1"
	ip_edit.custom_minimum_size.x = 260
	ip_edit.add_theme_font_size_override("font_size", 18)
	row.add_child(ip_edit)
	row.add_child(_btn("Katıl (KAEL olarak)", func(): _join(ip_edit.text.strip_edges()), 330))
	m.add_child(row)
	menu_status = _lab("", 16, Color(0.6, 0.9, 0.6), 830.0)
	m.add_child(menu_status)
	m.add_child(_lab("TEK BİLGİSAYAR (test): R ile Veyra/Kael arasında geçersiniz. Gerçek iki oyunculu mod DEĞİLDİR.", 15, Color(1, 0.65, 0.55), 830.0))
	m.add_child(_btn("Tek bilgisayar · rol değiştirerek oyna (9A'dan)", func(): _start_local(0), 830))
	var lrow := HBoxContainer.new()
	lrow.add_theme_constant_override("separation", 10)
	lrow.add_child(_btn("Doğrudan 9B (Saatin Arkası)", func(): _start_local(1), 410))
	lrow.add_child(_btn("Doğrudan 9C (Bir Numara, İki Kayıt)", func(): _start_local(2), 410))
	m.add_child(lrow)
	var prow2 := HBoxContainer.new()
	prow2.add_theme_constant_override("separation", 10)
	menu_pick = OptionButton.new()
	menu_pick.focus_mode = Control.FOCUS_NONE
	menu_pick.custom_minimum_size.x = 520
	for si in range(3, STAGES.size()):
		menu_pick.add_item(String(STAGES[si]["title"]))
	prow2.add_child(menu_pick)
	prow2.add_child(_btn("Seçili bölümü başlat (tek bilgisayar)", func(): _start_local(menu_pick.selected + 3), 300))
	m.add_child(prow2)
	m.add_child(_btn("Oyundan çık", func(): _quit_game(), 830))
	m.add_child(_lab("KONTROLLER: WASD yürü · Fare bak · E etkileşim · F Hat'ta konuş · P telefon (mesajlar, çağrı kayıtları) · T oyuncu kanalı · ENTER Hat'a geç · Esc duraklat", 14, Color(0.8, 0.8, 0.8), 830.0))

	# telefon (mesajlar / cagri kayitlari / defter)
	var ph := _panel(760, ui)
	phone_panel = _root_of(ph)
	ph.add_child(_lab("TELEFON", 24, Color(0.6, 0.9, 0.8)))
	phone_tabs = HBoxContainer.new()
	ph.add_child(phone_tabs)
	phone_body = RichTextLabel.new()
	phone_body.bbcode_enabled = true
	phone_body.custom_minimum_size = Vector2(710, 300)
	phone_body.add_theme_font_size_override("normal_font_size", 18)
	phone_body.add_theme_font_size_override("bold_font_size", 18)
	phone_body.add_theme_font_size_override("italics_font_size", 16)
	ph.add_child(phone_body)
	ph.add_child(_btn("Kapat (Esc)", func(): _set_modal(""), 200))

	# oyuncu kanali
	var ct := _panel(700, ui)
	chat_panel = _root_of(ct)
	ct.add_child(_lab("OYUNCU KANALI — oyun dışı (karakterler duymaz)", 20, Color(1, 0.7, 0.5)))
	chat_body = RichTextLabel.new()
	chat_body.bbcode_enabled = true
	chat_body.custom_minimum_size = Vector2(650, 200)
	chat_body.scroll_following = true
	chat_body.add_theme_font_size_override("normal_font_size", 17)
	ct.add_child(chat_body)
	chat_edit = LineEdit.new()
	chat_edit.placeholder_text = "Eşine yaz ve ENTER'a bas…"
	chat_edit.add_theme_font_size_override("font_size", 18)
	chat_edit.text_submitted.connect(_on_chat)
	ct.add_child(chat_edit)
	ct.add_child(_btn("Kapat (Esc)", func(): _set_modal(""), 200))

	# sembol secici (Veyra'nin tarifi)
	var pk := _panel(700, ui)
	picker_panel = _root_of(pk)
	pk.add_child(_lab("Veyra dolabın plakasını anlatıyor", 22, Color(0.55, 0.75, 1.0)))
	pk.add_child(_lab("Gördüğün düzeni soldan sağa seç. Kael bunu telefondan duyacak.", 16, Color(0.8, 0.8, 0.8), 650.0))
	var prow := HBoxContainer.new()
	pk.add_child(prow)
	for pos in ["Sol", "Orta", "Sağ"]:
		var v := VBoxContainer.new()
		v.add_child(_lab(pos, 16))
		var ob := OptionButton.new()
		ob.focus_mode = Control.FOCUS_NONE
		for k in SYM_KEYS:
			ob.add_item(SYM[k])
		ob.custom_minimum_size.x = 200
		v.add_child(ob)
		prow.add_child(v)
		picker_obs.append(ob)
	pk.add_child(_btn("Söyle", func(): _veyra_describe([SYM_KEYS[picker_obs[0].selected], SYM_KEYS[picker_obs[1].selected], SYM_KEYS[picker_obs[2].selected]]), 300))

	# karo tarifi secici (Veyra, 9B)
	var pk2 := _panel(700, ui)
	picker2_panel = _root_of(pk2)
	pk2.add_child(_lab("Veyra anahtarın yerini tarif ediyor", 22, Color(0.55, 0.75, 1.0)))
	pk2.add_child(_lab("Saydığın karoları seç: kapı kenarından kaç karo içeride, tavandan kaç karo aşağıda. Kael bunu telefondan duyacak.", 16, Color(0.8, 0.8, 0.8), 650.0))
	var p2row := HBoxContainer.new()
	pk2.add_child(p2row)
	for spec in [["Kapıdan (karo içeri)", 14], ["Tavandan (karo aşağı)", 7]]:
		var v2 := VBoxContainer.new()
		v2.add_child(_lab(spec[0], 16))
		var ob2 := OptionButton.new()
		ob2.focus_mode = Control.FOCUS_NONE
		for n in range(1, int(spec[1]) + 1):
			ob2.add_item(str(n))
		ob2.custom_minimum_size.x = 260
		v2.add_child(ob2)
		p2row.add_child(v2)
		p2_obs.append(ob2)
	pk2.add_child(_btn("Söyle", func(): _veyra_tiles(p2_obs[0].selected + 1, p2_obs[1].selected + 1), 300))

	var lp := _panel(560, ui)
	locs_panel = _root_of(lp)
	lp.add_child(_lab("MEKÂN SEÇ", 24, Color(0.95, 0.85, 0.55)))
	lp.add_child(_lab("Prototip kısayolu: hastane haritası yerine mekânlar arasında doğrudan geçersin.", 15, Color(0.8, 0.8, 0.8), 520.0))
	locs_box = VBoxContainer.new()
	locs_box.add_theme_constant_override("separation", 6)
	lp.add_child(locs_box)
	lp.add_child(_btn("Kapat (Esc)", func(): _set_modal(""), 200))

	var cp := _panel(800, ui)
	choice_panel = _root_of(cp)
	choice_title = _lab("", 22, Color(0.95, 0.85, 0.55))
	cp.add_child(choice_title)
	choice_q = _lab("", 18, Color.WHITE, 750.0)
	cp.add_child(choice_q)
	choice_box = VBoxContainer.new()
	choice_box.add_theme_constant_override("separation", 6)
	cp.add_child(choice_box)
	choice_edit = LineEdit.new()
	choice_edit.add_theme_font_size_override("font_size", 22)
	choice_edit.visible = false
	cp.add_child(choice_edit)
	cp.add_child(_btn("Vazgeç (Esc)", func(): _set_modal(""), 200))

	var lb := _panel(900, ui)
	lobby_panel = _root_of(lb)
	lb.add_child(_lab("ÇEVRİM İÇİ LOBİ", 30, Color(0.95, 0.85, 0.55)))
	lb.add_child(_update_row())
	lobby_status = _lab("", 17, Color(0.6, 0.9, 0.6), 850.0)
	lb.add_child(lobby_status)
	var crow := HBoxContainer.new()
	crow.add_theme_constant_override("separation", 10)
	room_edit = LineEdit.new()
	room_edit.text = "Yesterday odası"
	room_edit.custom_minimum_size.x = 330
	room_edit.add_theme_font_size_override("font_size", 18)
	crow.add_child(room_edit)
	role_opt = OptionButton.new()
	role_opt.focus_mode = Control.FOCUS_NONE
	role_opt.add_item("Ben VEYRA'yım (Yıl 0, geçmiş)")
	role_opt.add_item("Ben KAEL'im (Yıl 1, bir yıl sonra)")
	role_opt.custom_minimum_size.x = 300
	crow.add_child(role_opt)
	crow.add_child(_btn("Oda kur", func(): _lobby_create(), 170))
	lb.add_child(crow)
	lb.add_child(_lab("AÇIK ODALAR", 18, Color(0.8, 0.85, 0.9)))
	lobby_box = VBoxContainer.new()
	lobby_box.add_theme_constant_override("separation", 6)
	lb.add_child(lobby_box)
	var lrow2 := HBoxContainer.new()
	lrow2.add_theme_constant_override("separation", 10)
	lrow2.add_child(_btn("Listeyi yenile", func(): _lobby_refresh(), 250))
	lobby_leave_btn = _btn("Odadan çık", func(): _lobby_leave_room(), 250)
	lobby_leave_btn.visible = false
	lrow2.add_child(lobby_leave_btn)
	lrow2.add_child(_btn("Bağlantıyı kes / ana menü", func(): _to_menu(), 300))
	lb.add_child(lrow2)

	var d := _panel(740, ui)
	doc_panel = _root_of(d)
	doc_title = _lab("", 24, Color(0.95, 0.85, 0.55))
	d.add_child(doc_title)
	doc_body = _lab("", 19, Color(0.95, 0.93, 0.85), 690.0)
	d.add_child(doc_body)
	d.add_child(_btn("Kapat (Esc)", func(): _set_modal(""), 200))

	var p := _panel(480, ui)
	pause_panel = _root_of(p)
	p.add_child(_lab("DURAKLATILDI", 28))
	p.add_child(_btn("Devam (Esc)", func(): _set_modal(""), 300))
	p.add_child(_btn("Yeniden başla", func(): _restart(), 300))
	p.add_child(_btn("Ana menüye dön", func(): _to_menu(), 300))
	p.add_child(_btn("Oyundan çık", func(): _quit_game(), 300))

	var e := _panel(860, ui)
	end_panel = _root_of(e)
	e.add_child(_lab("BÖLÜM TAMAMLANDI", 34, Color(0.95, 0.85, 0.55)))
	end_body = _lab("", 18, Color.WHITE, 810.0)
	e.add_child(end_body)
	next_btn = _btn("Sonraki bulmaca →", func(): _next_stage(), 300)
	e.add_child(next_btn)
	e.add_child(_btn("Devam (bölümü tekrar gez)", func(): _end_continue(), 300))
	e.add_child(_btn("Yeniden başla", func(): _restart(), 300))
	e.add_child(_btn("Ana menüye dön", func(): _to_menu(), 300))
	e.add_child(_btn("Oyundan çık", func(): _quit_game(), 300))

	trans_panel = ColorRect.new()
	(trans_panel as ColorRect).color = Color(0, 0, 0, 1)
	trans_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	ui.add_child(trans_panel)
	trans_label = _lab("", 38, Color(0.95, 0.85, 0.55))
	trans_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var tcc := CenterContainer.new()
	tcc.set_anchors_preset(Control.PRESET_FULL_RECT)
	trans_panel.add_child(tcc)
	tcc.add_child(trans_label)

	# sinematik kamera siniri (letterbox) + dürüstlük etiketi
	for i in range(2):
		var b := ColorRect.new()
		b.color = Color(0, 0, 0, 1)
		b.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.set_anchors_preset(Control.PRESET_TOP_WIDE if i == 0 else Control.PRESET_BOTTOM_WIDE)
		b.custom_minimum_size.y = 70
		if i == 0:
			b.offset_bottom = 70
		else:
			b.offset_top = -70
		b.visible = false
		ui.add_child(b)
		bars.append(b)
	cine_mark = _lab("GEÇİCİ MANKEN — gerçek karakter modeli henüz yok · E: atla", 15, Color(1, 0.8, 0.5))
	ui.add_child(cine_mark)
	cine_mark.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	cine_mark.position = Vector2(20, 690)
	cine_mark.visible = false

	flash = ColorRect.new()
	flash.color = Color(0, 0, 0, 0)
	flash.set_anchors_preset(Control.PRESET_FULL_RECT)
	flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.add_child(flash)


func _toast(text: String, secs: float = 4.0) -> void:
	toast_id += 1
	var my := toast_id
	toast_label.text = text
	await get_tree().create_timer(secs).timeout
	if my == toast_id:
		toast_label.text = ""


func _flash() -> void:
	flash.color = Color(0, 0, 0, 1)
	var tw := create_tween()
	tw.tween_property(flash, "color:a", 0.0, 0.7)


# ------------------------------------------------------------ akis
func _restart() -> void:
	_go_stage(stage)


func _next_stage() -> void:
	if stage < STAGES.size() - 1:
		_go_stage(stage + 1)


func _go_stage(st: int) -> void:
	if net:
		if _has_partner():
			_net_do("ev_start", [st])
		else:
			_toast("Eş bağlı değil.", 3.0)
	else:
		_start(st)


func _start_local(st: int = 0) -> void:
	net = false
	role = 0
	_start(st)


func ev_start(a: Array) -> void:
	_start(int(a[0]) if a.size() > 0 else 0)


func _start(st: int = 0) -> void:
	run_id += 1
	phase = Phase.FAZ1
	stage = clampi(st, 0, STAGES.size() - 1)
	CALL = [CALL_A, CALL_B, CALL_C][stage] if stage < 3 else Array(STAGES[stage].get("call", []))
	post = false
	dflags = {}
	dseq = {}
	if stage == 0:
		defter = []
	if not net:
		role = 0
	chk = [{}, {}]
	for r in range(2):
		for t in STAGES[stage]["tasks"][r]:
			chk[r][t[0]] = false
	key_found = false
	room_open = false
	letter_read = false
	card_open = false
	revealed = [false, false]
	if _is_dyn():
		dyn.load_stage(Array(STAGES[stage].get("spots", [])))
	else:
		level.set_stage(stage)
		level.reset_stage_props()
	next_btn.visible = false
	v_desc = []
	door_open = false
	doc_read = false
	seq = []
	attempts = 0
	first_try_ok = false
	describe_correct = false
	picked = [false, false]
	call_state = "idle"
	call_idx = 0
	call_log = []
	chat_log = []
	noise_until = 0.0
	sub_until = 0.0
	sub_label.text = ""
	in_cine = false
	t_start = Time.get_ticks_msec() / 1000.0
	var sp := Vector3(0, 0.02, 9.5)
	saved_pos = [sp, sp]
	if _is_dyn():
		var spw: Array = STAGES[stage].get("spawn", ["kose", "kose"])
		saved_pos = [dyn.spawn(spw[0]), dyn.spawn(spw[1])]
	saved_yaw = [0.0, 0.0]
	saved_pitch = [0.0, 0.0]
	for m in mans:
		m.visible = false
	_enter_role()
	_set_modal("")
	if STAGES[stage].get("cine", "") == "final":
		_play_final()
		return
	_cine_open()


func _enter_role() -> void:
	player.position = saved_pos[role]
	player.yaw = saved_yaw[role]
	player.pitch = saved_pitch[role]
	player.apply_look()
	player.cam.make_current()
	level.apply_variant(role == 1, (door_open or stage > 0) and role == 1)
	_apply_reveals()
	_dyn_refresh()
	_set_ambience()
	if portrait_man != null:
		portrait_man.queue_free()
	portrait_man = ManScript.new()
	portrait_vp.add_child(portrait_man)
	portrait_man.setup(1 - role)
	_update_hud()


func _apply_reveals() -> void:
	# 9B: saat/pano kaymasi ve gizli karo, rolun kendi durumuna gore (yerel testte paylasilan sahne karismasin)
	level.clock_node.position.z = level.HOOK_Z + 0.55 if revealed[0] else level.HOOK_Z
	level.pano_node.position.z = level.HOOK_Z + 0.55 if revealed[1] else level.HOOK_Z
	level.tile_plate.position.x = level.PLATE_X_OPEN if (key_found and role == 1) else level.PLATE_X
	level.clock_open = revealed[role]
	level.apply_variant(role == 1, (door_open or stage > 0) and role == 1)


func _switch_role() -> void:
	saved_pos[role] = player.position
	saved_yaw[role] = player.yaw
	saved_pitch[role] = player.pitch
	role = 1 - role
	_enter_role()
	_flash()
	_toast("Şimdi: %s — %s" % [NAMES[role], "Yıl 0, geçmiş" if role == 0 else "Yıl 1, bir yıl sonra"], 3.0)


func _ready_role(r: int) -> bool:
	for k in chk[r]:
		if not chk[r][k]:
			return false
	return true


func _try_start_hat() -> void:
	if phase == Phase.HAT and post:
		_net_do("ev_finish", [])
	elif _ready_role(0) and _ready_role(1):
		if bool(STAGES[stage].get("no_hat", false)):
			_net_do("ev_finish", [])
		else:
			_net_do("ev_hat_go", [])
	else:
		_toast("Önce iki rolün de Faz 1 görevleri bitmeli.", 3.5)


func ev_hat_go(_a: Array) -> void:
	_start_hat()


func _start_hat() -> void:
	var my := run_id
	phase = Phase.HAT
	saved_pos[role] = player.position
	trans_label.text = "%s\nSessiz Saat — Hat açıldı\n\n(prototip geçişi: yedi saat beklemeden)" % STAGES[stage]["hat"]
	_set_modal("trans")
	await get_tree().create_timer(2.6).timeout
	if my != run_id:
		return
	var hp := Vector3(1.5, 0.02, -9.9)
	saved_pos = [hp, hp]
	if _is_dyn():
		var hl: Array = STAGES[stage].get("hatloc", ["kose", "kose"])
		saved_pos = [dyn.spawn(hl[0]), dyn.spawn(hl[1])]
		dyn.show_phone(hl, true)
	saved_yaw = [-0.35, -0.35]
	saved_pitch = [0.0, 0.0]
	_enter_role()
	_set_modal("")
	_flash()
	_beep("ring")
	_toast("HAT AÇIK. Duvardaki telefona E ile yaklaş ve ahizeyi kaldır.", 6.0)


func _try_interact() -> void:
	var id: String = player.get_target_id()
	if id != "":
		_interact(id)


func _mark(key: String) -> void:
	if not chk[role][key]:
		_net_do("ev_chk", [role, key])


func ev_chk(a: Array) -> void:
	chk[int(a[0])][String(a[1])] = true
	_update_hud()


func ev_flag(a: Array) -> void:
	var n: String = a[0]
	if n in FLAG_ALLOWED:
		set(n, a[1])
		if n == "door_open" and a[1] and role == 1:
			var tw := create_tween()
			tw.tween_property(level.door_pivot, "rotation:y", deg_to_rad(-100.0), 1.4)
		_update_hud()


func _flag(n: String, v: Variant) -> void:
	_net_do("ev_flag", [n, v])


func _teleport(pos: Vector3, yaw: float) -> void:
	_flash()
	player.position = pos
	player.yaw = yaw
	player.pitch = 0.0
	player.apply_look()


func _reveal(key_role: int) -> void:
	if revealed[key_role]:
		return
	revealed[key_role] = true
	var node: Node3D = level.clock_node if key_role == 0 else level.pano_node
	var tw := create_tween()
	tw.tween_property(node, "position:z", level.HOOK_Z + 0.55, 0.6)
	level.clock_open = true
	level.apply_variant(role == 1, (door_open or stage > 0) and role == 1)


func _dyn_id(id: String) -> int:
	if id.length() > 1 and id[0] == "d" and id.substr(1).is_valid_int():
		return int(id.substr(1))
	return -1


func _interact(id: String) -> void:
	var di := _dyn_id(id)
	if di >= 0:
		if _is_dyn():
			_dyn_interact(di)
		return
	const A_IDS := ["label", "btn_0", "btn_1", "btn_2", "note", "doc"]
	if stage > 0 and id in A_IDS:
		_toast("Dolap önceki bulmacada çözüldü (9A). Şimdi buna gerek yok.", 3.0)
		return
	match id:
		"clock":
			if stage == 1:
				_mark("clock")
				_reveal(role)
				if role == 0:
					_toast("Saatin arkasında ince bir kanca ve ona asılı küçük bir pirinç anahtar: \"214/216\" kazınmış. Yedek anahtar. Aysel her gece 04.00'te saate bakıyor.", 8.0)
				else:
					_toast("Pano yerinde. Arkasında kanca var ama anahtar yok: yalnızca yapışkan bant izi ve altında kazınmış küçük bir ok (aşağı).", 8.0)
		"tiles":
			if stage == 1:
				_mark("tiles")
				if role == 0:
					_toast("Karolar 25×25 cm. Kapı kenarından saydım: saatin merkezi 11. karoda, tavandan 3 karo aşağıda. Bunu Kael'e tarif edeceğim.", 7.0)
				else:
					_toast("Kapı kenarından 11 karo, tavandan 3 karo: kanca tam burada. Anahtar yok.", 6.0)
		"tile_below":
			if stage == 1:
				if role != 1:
					_toast("Karo normal görünüyor.", 2.5)
				elif key_found:
					_toast("Boşluk boş. Anahtar bende.", 2.5)
				elif phase != Phase.HAT or call_idx < 3:
					_toast("Karo sağlam görünüyor. Veyra'nın tarifine ihtiyacın var.", 4.0)
				else:
					_flag("key_found", true)
					level.tile_plate.position.x = level.PLATE_X_OPEN
					_beep("ok")
					_toast("Karo içeri kaydı: gizli küçük bir boşluk. Pirinç anahtar, üzerinde \"214/216\".", 6.0)
		"door214":
			if stage == 1:
				if role != 1:
					_toast("214. Kapı kilitli.", 3.0)
				elif not key_found:
					_toast("Kilitli. Anahtar lazım.", 3.0)
				else:
					if not room_open:
						_flag("room_open", true)
					_teleport(level.ROOM_C + Vector3(0, 0.02, 0.9), 0.0)
					_toast("Oda 214. Yatak toplanmış, çarşaf yeni. Pencerede aynı ağaç. Dolabın arka tahtası hâlâ gevşek.", 7.0)
			else:
				_toast("214. Kapı kilitli.", 3.0)
		"door214_out":
			_teleport(Vector3(-0.8, 0.02, -0.3), -PI / 2.0)
		"back_panel":
			if role == 1 and stage == 1:
				_flag("letter_read", true)
				_show_doc("Dolabın arka tahtası — Not-1", "Arka tahta gevşekti. Ardında Veyra'nın dosya fotokopileri ve bir mektup:\n\n" + LETTER)
		"listen":
			if stage == 2:
				if role == 0:
					_mark("listen")
					_beep("no")
					_show_doc("Kapı aralığından (Dinle)", LISTEN_TEXT)
				else:
					_toast("Kapı kapalı. İçeriden ses gelmiyor.", 3.0)
		"drawer":
			if stage == 2:
				if role == 1:
					_mark("drawer")
					_toast("İndeks çekmecesinde iki benzer kart: SS-0417 ve SS-0471. Hangisi V-2144/K'ya ait, ayırt edemiyorsun.", 7.0)
				else:
					_toast("Arşivin indeks çekmecesi.", 2.5)
		"card_0417", "card_0471":
			if stage == 2 and role == 1:
				if card_open:
					_toast("Kart zaten açık.", 2.0)
				elif phase != Phase.HAT or call_idx < 3:
					_toast("Hangisi olduğunu bilmiyorsun. Veyra'nın duyduğu sıraya ihtiyacın var.", 4.0)
				elif id == "card_0417":
					_flag("first_try_ok", attempts == 0)
					_flag("card_open", true)
					_beep("ok")
					_show_doc("İndeks kartı — SS-0417", "V-2144/K — KAPATILDI — SS-0417'ye devredildi — Bodrum, K2.")
				else:
					_flag("attempts", attempts + 1)
					_beep("no")
					_toast("SS-0471: kart başka bir dosyaya ait. V-2144/K bu kartta yok. (Deneme: %d)" % (attempts + 1), 5.0)
		"label":
			_mark("label")
			if role == 0:
				_toast("Dolabın etiketi: GECE SERVİS — ÇİZELGE. Altında üç düğmeli bir plaka var.", 5.0)
			else:
				_toast("Boya soluk ama okunuyor: GECE SERVİS — ÇİZELGE. Plaka bir yılda aşınmış.", 5.0)
		"btn_0", "btn_1", "btn_2":
			var i: int = int(id.substr(4))
			if phase == Phase.HAT and role == 1:
				if door_open:
					_toast("Dolap zaten açık.", 2.5)
				else:
					_press_button(i)
			elif role == 0:
				_mark("plate")
				_toast("Plaka: solda üçgen, ortada halka, sağda çizgi. Düğmeler yerinden oynamıyor (bu zamanda etkisiz).", 6.0)
			else:
				_mark("plate")
				_toast("Orta düğmede halka net. İki yanda kabartma aşınmış, hangisi hangisi okunmuyor. Bir ipucu ve Veyra'nın tarifi lazım.", 7.0)
		"note":
			if role == 1:
				_mark("note")
				_show_doc("Eski kâğıt", "Masanın üstünde unutulmuş bir kâğıt. Orhan'ın dizesi:\n\n\"%s\"\n\n(Sıra ipucu: halka → çizgi → üçgen.)" % POEM)
		"binder":
			if stage == 2 and role == 1:
				_mark("num")
				_show_doc("Arşiv giriş defteri (arka kapak)", "Arka kapakta kurşun kalemle bir numara: V-2144/K.\nBölüm 7'de öğrendiğin dosya numarası bu.")
			else:
				_show_doc("Arşiv giriş defteri", "Sayfaların kenarlarında üç sembol çizili: halka, çizgi, üçgen." + (" Son sayfalar silik." if role == 1 else ""))
		"phone":
			if phase == Phase.FAZ1:
				_toast("Hat sessiz. (Hat yalnızca gece açılır.) Önce Faz 1 görevlerini bitir.", 4.0)
			elif call_state == "idle" or (call_state == "waiting" and not picked[role]):
				_net_do("ev_pick", [role])
			else:
				_toast("Hat zaten açık. Konuşmak için F.", 3.0)
		"doc":
			if role == 1 and door_open:
				_flag("doc_read", true)
				_show_doc("GECE SERVİS — ÇİZELGE (eski sayfalar)", "• Mine — 17 Eylül — △ — Aysel/Nuray\n• Defne — 29 Ekim (Perşembe) — △ — Aysel/Nuray\n• Takvimde perşembe ve pazartesi geceleri işaretli.\n• Son satır: Veyra — △ — 14 Aralık\n\nKael son satırı gördü. Veyra'ya söylemek istiyor.")
	_update_hud()


func _show_doc(title: String, body: String) -> void:
	doc_title.text = title
	doc_body.text = body
	_set_modal("doc")


func _press_button(i: int) -> void:
	var sym: String = PLATE[i]
	_beep(["l", "m", "r"][i])
	var b: Node3D = level.btn_nodes[i]
	var tw := create_tween()
	tw.tween_property(b, "position:z", 0.05, 0.08)
	tw.tween_property(b, "position:z", 0.075, 0.12)
	seq.append(sym)
	if seq.size() < 3:
		_toast("Basılan düğme: %d / 3" % seq.size(), 2.0)
		return
	attempts += 1
	var ok: bool = (seq == SOLUTION)
	seq = []
	if ok:
		_flag("first_try_ok", attempts == 1)
		_flag("attempts", attempts)
		_beep("ok")
		_flag("door_open", true)
		_toast("Tık. Dolap açıldı! İçinde eski çizelge sayfaları var (E ile oku).", 6.0)
	else:
		_flag("attempts", attempts)
		_beep("no")
		_toast("Dolap açılmıyor. Düğmeler başa döndü. (Deneme: %d)" % attempts, 4.0)


# ------------------------------------------------------------ telefon gorusmesi (Hikaye Hatti)
func ev_pick(a: Array) -> void:
	var r: int = int(a[0])
	picked[r] = true
	if r == role:
		_cine_call()
	var both: bool = picked[0] and picked[1]
	if call_state == "idle":
		call_state = "waiting"
	if both or (not net and picked[r]):
		call_state = "connected"
		call_t0 = Time.get_ticks_msec() / 1000.0
		_beep("ring")
	_update_hud()


func _call_text(i: int) -> String:
	var e: Dictionary = CALL[i]
	var t: String = e["t"]
	if e.get("sp", "") == "describe" and v_desc.size() == 3:
		return "%s Sol tarafta %s, ortada %s, sağda bir %s." % [t, WORD[v_desc[0]], WORD[v_desc[1]], WORD[v_desc[2]]]
	if e.get("sp", "") == "infer" and v_desc.size() == 3:
		return "O zaman sol %s, sağ %s." % [WORD[v_desc[0]], WORD[v_desc[2]]]
	if e.get("sp", "") == "tiles" and v_desc.size() == 2:
		return "Anahtar, %d karo içeride, tavandan %d karo aşağıda." % [int(v_desc[0]), int(v_desc[1])]
	return t


func _gate_ok(i: int) -> bool:
	var e: Dictionary = CALL[i]
	if not e.has("gate"):
		return true
	if _is_dyn():
		return bool(dflags.get(String(e["gate"]), false))
	return bool(get(e["gate"]))


func _speaker_ok(i: int) -> bool:
	return net == false or int(CALL[i]["s"]) == role


func _press_f() -> void:
	if call_state != "connected" or call_idx >= CALL.size():
		if call_state == "ended" and role == 0 and phase == Phase.HAT and not post:
			_net_do("ev_finish", [])
		return
	if Time.get_ticks_msec() / 1000.0 < noise_until:
		return
	var i := call_idx
	if not _gate_ok(i) or not _speaker_ok(i):
		return
	if CALL[i].get("sp", "") == "describe" and v_desc.size() != 3:
		_set_modal("picker")
		return
	if CALL[i].get("sp", "") == "tiles" and v_desc.size() != 2:
		_set_modal("picker2")
		return
	if CALL[i].get("sp", "") == "infer" and v_desc.size() != 3:
		return
	_net_do("ev_call_say", [i, _call_text(i)])


func ev_call_say(a: Array) -> void:
	var i: int = int(a[0])
	if i != call_idx:
		return
	var e: Dictionary = CALL[i]
	call_log.append({"s": int(e["s"]), "t": String(a[1]), "time": Time.get_ticks_msec() / 1000.0 - call_t0})
	call_idx = i + 1
	sub_until = Time.get_ticks_msec() / 1000.0 + 7.0
	_beep("ring" if false else "m")
	if e.get("noise", false):
		noise_until = Time.get_ticks_msec() / 1000.0 + 2.4
		sfx.stream = tones["static"]
		sfx.play()
	if call_idx >= CALL.size():
		call_state = "ended"
	_update_sub()
	_update_hud()


func _update_sub() -> void:
	var s := ""
	var from := maxi(0, call_log.size() - 2)
	for j in range(from, call_log.size()):
		var e: Dictionary = call_log[j]
		var col := "#8fb8ff" if int(e["s"]) == 0 else "#ffcf7a"
		var dim := "" if j == call_log.size() - 1 else "[color=#888888]"
		var dim_end := "" if j == call_log.size() - 1 else "[/color]"
		s += "%s[color=%s][b]%s:[/b][/color] %s%s\n" % [dim, col, NAMES[int(e["s"])], e["t"], dim_end]
	sub_label.text = s


func _veyra_describe(d: Array) -> void:
	_net_do("ev_vdesc", [d])
	_flag("describe_correct", d == PLATE)
	_set_modal("")
	_net_do("ev_call_say", [call_idx, _call_text(call_idx)])


func _veyra_tiles(cols: int, rows: int) -> void:
	_net_do("ev_vdesc", [[cols, rows]])
	_flag("describe_correct", cols == 11 and rows == 3)
	_set_modal("")
	_net_do("ev_call_say", [call_idx, _call_text(call_idx)])


func ev_vdesc(a: Array) -> void:
	v_desc = a[0]
	if stage == 1:
		describe_correct = (v_desc.size() == 2 and int(v_desc[0]) == 11 and int(v_desc[1]) == 3)
	else:
		describe_correct = (v_desc == PLATE)


func _on_chat(text: String) -> void:
	var t := text.strip_edges()
	chat_edit.text = ""
	if t != "":
		_net_do("ev_chat", [role, t])


func ev_chat(a: Array) -> void:
	chat_log.append({"from": int(a[0]), "text": String(a[1])})
	if modal == "chat":
		_render_chat()
	elif int(a[0]) != role:
		_beep("ring")
		_toast("Oyuncu kanalı: %s yazdı (T ile aç — oyun dışı mesaj)." % NAMES[int(a[0])], 3.5)


func _render_chat() -> void:
	var bb := ""
	for e in chat_log:
		bb += "[color=%s][b]%s (oyuncu):[/b][/color] %s\n" % ["#8fb8ff" if e["from"] == 0 else "#ffcf7a", NAMES[e["from"]], e["text"]]
	if chat_log.is_empty():
		bb = "[i]Henüz mesaj yok.[/i]"
	chat_body.text = bb


# ------------------------------------------------------------ telefon uygulamasi (P)
func _open_phone() -> void:
	_set_modal("phone")


func _render_phone() -> void:
	for c in phone_tabs.get_children():
		c.queue_free()
	phone_tabs.add_child(_btn("Mesajlar" if role == 1 else "Defter", func(): phone_tab = "msg"; _render_phone(), 160))
	phone_tabs.add_child(_btn("Çağrı kayıtları", func(): phone_tab = "log"; _render_phone(), 200))
	var bb := ""
	if phone_tab == "msg" and role == 1:
		bb += "[b]Veyra[/b] (eski hesap, profil: boş çerçeve)\n[i]Son görülme: bir yıl önce (13 Aralık)[/i]\n\n"
		bb += "[color=#ffcf9a]Veyra:[/color] Beni gerçekten tanıdığını düşünüyorsan, sana anlattığım şeyleri hatırla. Hastanede her şey göründüğü gibi değil.\n[i]11 Kasım · 02.10[/i]\n\n"
		bb += "[right][color=#9fd0ff]Kimsin?[/color]\n[i]iletilmedi[/i][/right]\n"
		bb += "[right][color=#9fd0ff]Kırmızı çay?[/color]\n[i]yanıt yok[/i][/right]\n"
	elif phone_tab == "msg":
		bb += "[b]Defter (Veyra)[/b]\n\n"
		bb += "• 16 Eylül, 19.00 — Mine çorbasını bitirmedi. Elleri üşüyordu.\n• 17 Eylül sabah — yatağı boş. Çarşaf yeni.\n• Mine — 17 Eylül — △\n"
		for d in defter:
			bb += "• " + String(d) + "\n"
	else:
		bb += "[b]Çağrı kayıtları[/b]\n\n"
		if role == 1:
			bb += "[color=#ff9a9a]Veyra'nın numarası[/color] — Abone şu anda kullanılmamaktadır.\n\n"
		if call_log.is_empty():
			bb += "[i]Hat henüz kullanılmadı.[/i]"
		else:
			bb += "[b]HAT · %s[/b] — görüşme dökümü (yeniden okuma)\n" % STAGES[stage]["hat"]
			for e in call_log:
				bb += "[color=%s][b]%s:[/b][/color] %s\n" % ["#8fb8ff" if e["s"] == 0 else "#ffcf7a", NAMES[e["s"]], e["t"]]
	phone_body.text = bb


# ------------------------------------------------------------ HUD
func _clock() -> String:
	return STAGES[stage]["day"] if phase == Phase.FAZ1 else STAGES[stage]["hat"]


func _check(v: bool) -> String:
	return "[x]" if v else "[ ]"


func _objective() -> String:
	var s := ""
	if phase == Phase.FAZ1:
		var c: Dictionary = chk[role]
		s = "%s\nFAZ 1 · İletişim kapalı · %s\n" % [STAGES[stage]["title"], NAMES[role]]
		for t in STAGES[stage]["tasks"][role]:
			s += "%s %s\n" % [_check(c[t[0]]), t[1]]
		if net:
			s += "Eş (%s): %s\n" % [NAMES[1 - role], "hazır" if _ready_role(1 - role) else "çalışıyor"]
		if _ready_role(0) and _ready_role(1):
			if bool(STAGES[stage].get("no_hat", false)):
				s += "\nİKİ ROL DE HAZIR — ENTER: bölümü bitir"
			else:
				s += "\nİKİ ROL DE HAZIR — ENTER: %s Hat'a geç" % STAGES[stage]["hat"]
		elif _ready_role(role):
			s += "\nHazırsın. " + ("Eşini bekle." if net else "R: diğer role geç.")
	elif phase == Phase.HAT:
		s = "HAT · %s\n" % NAMES[role]
		if post:
			return s + "Hat kapandı. Bölümün devamını gez (M: mekân, E: etkileşim). ENTER: bölümü bitir."
		match call_state:
			"idle":
				s += "Duvardaki telefona git (E), ahizeyi kaldır."
			"waiting":
				s += "Ahize kalktı. Eşinin açmasını bekle."
			"connected":
				if call_idx < CALL.size():
					var e: Dictionary = CALL[call_idx]
					if not _gate_ok(call_idx):
						s += String(STAGES[stage]["gates"].get(call_idx, "Gerekli eylemi yap (E).")) if role == 1 else "Kael'i bekle…"
					elif int(e["s"]) == role or not net:
						s += "Konuşma sırası: %s. F ile söyle." % NAMES[int(e["s"])]
					else:
						s += "%s konuşacak…" % NAMES[int(e["s"])]
			"ended":
				s += "Görüşme bitti. " + ("F: Defter'e işle." if role == 0 else "Veyra'nın Defter'e işlemesini bekle." if net else "R: Veyra'ya geç, F: Defter'e işle.")
	return s


func _update_hud() -> void:
	if obj_label == null:
		return
	_dyn_refresh()
	obj_label.text = _objective()
	role_label.text = "%s · %s · %s" % [NAMES[role].to_upper(), "YIL 0" if role == 0 else "YIL 1", _clock()]
	role_label.add_theme_color_override("font_color", Color(0.55, 0.75, 1.0) if role == 0 else Color(1.0, 0.8, 0.45))
	call_panel.visible = (call_state == "connected" or call_state == "ended") and phase == Phase.HAT
	call_names.text = "Veyra ↔ Kael"
	channel_label.text = "F: Hat'ta konuş (karakterler)  ·  P: Telefon  ·  " + ("T: oyuncu kanalı (oyun dışı)  ·  " if net else "R: rol değiştir (test)  ·  ") + "E: etkileşim"


func _process(_delta: float) -> void:
	var now := Time.get_ticks_msec() / 1000.0
	if call_panel != null and call_panel.visible:
		var noisy := now < noise_until
		var dur := int(now - call_t0)
		call_status.text = ("HAT PARAZİTİ (kum sesi)" if noisy else "Bağlı") + " · %02d:%02d" % [dur / 60, dur % 60]
		call_status.add_theme_color_override("font_color", Color(1, 0.6, 0.5) if noisy else Color(0.6, 0.95, 0.8))
	if sub_label != null and sub_until > 0.0 and now > sub_until:
		sub_label.text = ""
		sub_until = 0.0
	if phase != Phase.FAZ1 and phase != Phase.HAT:
		return
	if modal != "" or in_cine:
		prompt_label.text = ""
		return
	var t := _prompt_for(player.get_target_id())
	if t == "" and phase == Phase.HAT:
		t = _f_prompt()
	prompt_label.text = t


func _f_prompt() -> String:
	if call_state == "connected" and call_idx < CALL.size():
		var i := call_idx
		if Time.get_ticks_msec() / 1000.0 < noise_until:
			return "[hat parazit]"
		if _gate_ok(i) and (not net or int(CALL[i]["s"]) == role):
			return "F — %s: «%s»" % [NAMES[int(CALL[i]["s"])], _call_text(i)]
	elif call_state == "ended" and role == 0:
		return "F — Defter'e işle: \"%s\"" % STAGES[stage]["defter"]
	return ""


func _prompt_for(id: String) -> String:
	var di := _dyn_id(id)
	if di >= 0:
		return ("E — " + String(STAGES[stage]["spots"][di]["t"]).capitalize()) if _is_dyn() else ""
	if stage > 0 and id in ["label", "btn_0", "btn_1", "btn_2", "note", "doc"]:
		return ""
	match id:
		"clock":
			return "" if stage != 1 else ("E — Saatin arkasına bak" if role == 0 else "E — Panonun arkasına bak")
		"tiles":
			return "E — Karoları say" if stage == 1 else ""
		"tile_below":
			return ("E — Karoyu it" if role == 1 else "E — Karoyu incele") if stage == 1 else ""
		"door214":
			return "E — 214 numaralı kapı"
		"door214_out":
			return "E — Odadan çık"
		"back_panel":
			return "E — Arka tahtayı çek" if role == 1 else ""
		"listen":
			return "E — Kapı aralığından dinle" if (stage == 2 and role == 0) else ""
		"drawer":
			return "E — İndeks çekmecesini incele" if stage == 2 else ""
		"card_0417", "card_0471":
			return "E — Kartı aç" if (stage == 2 and role == 1) else ""
		"label":
			return "E — Etiketi oku"
		"btn_0", "btn_1", "btn_2":
			if phase == Phase.HAT and role == 1 and not door_open:
				return "E — Düğmeye bas"
			return "E — Plakayı incele"
		"note":
			return "E — Kâğıdı al" if role == 1 else ""
		"binder":
			return "E — Defteri aç"
		"phone":
			return "E — Ahizeyi kaldır (Hat)" if phase == Phase.HAT else "E — Telefon"
		"doc":
			return "E — Çizelgeyi oku" if (role == 1 and door_open) else ""
	return ""


# ------------------------------------------------------------ dis kamera (sinematik)
func _cine_begin(label_text: String) -> void:
	in_cine = true
	player.active = false
	for b in bars:
		b.visible = true
	cine_mark.visible = true
	cine_mark.text = "GEÇİCİ MANKEN — gerçek karakter modeli henüz yok · E: atla · " + label_text
	hud_root.visible = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	cam_ext.make_current()


func _cine_end() -> void:
	in_cine = false
	for b in bars:
		b.visible = false
	cine_mark.visible = false
	for m in mans:
		m.visible = false
		m.walking = false
		m.phone_pose = false
	player.cam.make_current()
	_update_mouse()


func _cine_open() -> void:
	if _is_dyn():
		_flash()
		_toast("Sen %s'sın (%s). %s" % [NAMES[role], "Yıl 0" if role == 0 else "Yıl 1", STAGES[stage]["intro"][role]], 9.0)
		return
	# Amac: oyuncuya KIM oldugunu ve nerede oldugunu goster (acilis, kurucu plan). Birinci sahis keşfe gecer.
	var my := run_id
	var man: Node3D = mans[role]
	var start := Vector3(0, 0.0, 9.5)
	var stop := Vector3(0, 0.0, 7.6)
	man.position = start
	man.rotation_degrees.y = 0
	man.visible = true
	man.walking = true
	_cine_begin("Açılış")
	cam_ext.position = Vector3(1.2, 1.5, 11.0)
	cam_ext.look_at(start + Vector3(0, 1.1, 0))
	var tw := create_tween().set_parallel(true)
	tw.tween_property(man, "position", stop, 3.4)
	tw.tween_property(cam_ext, "position", Vector3(0.9, 1.3, 9.0), 3.4)
	var t := 0.0
	while t < 3.5 and in_cine and my == run_id:
		cam_ext.look_at(man.position + Vector3(0, 1.1, 0))
		await get_tree().process_frame
		t += get_process_delta_time()
	if my != run_id:
		return
	tw.kill()
	saved_pos[role] = Vector3(0, 0.02, 7.6)
	player.position = saved_pos[role]
	_cine_end()
	_toast("Sen %s'sın (%s). %s" % [NAMES[role], "Yıl 0" if role == 0 else "Yıl 1", STAGES[stage]["intro"][role]], 7.0)


func _cine_call() -> void:
	if _is_dyn():
		_beep("ring")
		_flash()
		return
	# Amac: ahizeyi kaldirma/baglanma duygusu; karakterin durusu ve ekspresyonu tek anda okunur. Kisa (3 sn).
	var my := run_id
	var man: Node3D = mans[role]
	man.position = Vector3(2.55, 0.0, -10.9)
	man.rotation_degrees.y = 0
	man.visible = true
	man.walking = false
	man.phone_pose = true
	_beep("ring")
	_cine_begin("Hat")
	cam_ext.position = Vector3(1.4, 1.55, -8.6)
	cam_ext.look_at(man.position + Vector3(0, 1.5, 0))
	var tw := create_tween()
	tw.tween_property(cam_ext, "position", Vector3(2.0, 1.65, -9.7), 3.0)
	var t := 0.0
	while t < 3.1 and in_cine and my == run_id:
		cam_ext.look_at(man.position + Vector3(0, 1.55, 0))
		await get_tree().process_frame
		t += get_process_delta_time()
	tw.kill()
	if my != run_id:
		return
	_cine_end()


func ev_finish(_a: Array) -> void:
	if _is_dyn() and phase == Phase.HAT and not post and _has_after():
		post = true
		_toast("Hat kapandı. Bu bölümün devamı: M ile mekân seç, bak, bitirince ENTER.", 8.0)
		var d0: Dictionary = STAGES[stage]
		if not (d0["defter_log"] in defter):
			defter.append(d0["defter_log"])
		_dyn_refresh()
		_update_hud()
		return
	if _is_dyn() and bool(STAGES[stage].get("final_next", false)):
		_play_fall_then_final()
		return
	phase = Phase.END
	var elapsed: float = Time.get_ticks_msec() / 1000.0 - t_start
	var mins: int = int(elapsed) / 60
	var secs: int = int(elapsed) % 60
	var st: Dictionary = STAGES[stage]
	if not (st["defter_log"] in defter):
		defter.append(st["defter_log"])
	var s: String = "%s\n\n" % st["title"] + String(st["end"]) + "\n\n— TEST ÖZETİ —\n"
	s += "Mod: %s\n" % ("Çevrim içi iki oyuncu" if net else "Tek bilgisayar / rol değiştirme")
	s += "Süre: %02d:%02d\n" % [mins, secs]
	if stage < 3:
		if stage != 1:
			s += "Toplam deneme: %d   İlk deneme doğru muydu: %s\n" % [attempts, "evet" if first_try_ok else "hayır"]
		if stage != 2:
			s += "Veyra'nın tarifi doğru muydu: %s" % ("evet" if describe_correct else "hayır / eksik")
	end_body.text = s
	next_btn.visible = stage < STAGES.size() - 1
	next_btn.text = "Sonraki → %s" % STAGES[mini(stage + 1, STAGES.size() - 1)]["title"]
	call_panel.visible = false
	_set_modal("end")
	_beep("ok")


# ------------------------------------------------------------ Bolum 10+ motoru (veri tablosundan)
func ev_dflag(a: Array) -> void:
	dflags[String(a[0])] = a[1]
	_dyn_refresh()
	_update_hud()


func _has_after() -> bool:
	for sp in STAGES[stage].get("spots", []):
		if String(sp.get("ph", "any")) == "after":
			return true
	return false


func _spot_visible(sp: Dictionary) -> bool:
	var r := int(sp.get("role", -1))
	if r != -1 and r != role:
		return false
	match String(sp.get("ph", "any")):
		"hat":
			return phase == Phase.HAT
		"after":
			return phase == Phase.HAT and post
	return true


func _dyn_refresh() -> void:
	if dyn == null or stage >= STAGES.size() or not _is_dyn():
		return
	var spots: Array = STAGES[stage].get("spots", [])
	if dyn.spot_nodes.size() != spots.size() or chk.size() != 2:
		return
	for i in range(spots.size()):
		dyn.set_visible_spot(i, _spot_visible(spots[i]) and phase != Phase.MENU and phase != Phase.END)
		var m := String(spots[i].get("mark", ""))
		dyn.set_done(i, m != "" and bool(chk[role].get(m, false)))


func _open_locs() -> void:
	for c in locs_box.get_children():
		c.queue_free()
	var list: Array = Array(STAGES[stage].get("locs", []))
	for hl in STAGES[stage].get("hatloc", []):
		if phase == Phase.HAT and not (hl in list):
			list.append(hl)
	for loc in list:
		locs_box.add_child(_btn(dyn.loc_name(loc), func(): _goto_loc(loc), 480))
	_set_modal("locs")


func _goto_loc(loc: String) -> void:
	_set_modal("")
	_teleport(dyn.spawn(loc), 0.0)


func _dyn_done(i: int) -> void:
	var sp: Dictionary = STAGES[stage]["spots"][i]
	var m := String(sp.get("mark", ""))
	if m != "" and chk[role].has(m):
		_mark(m)
	var f := String(sp.get("flag", ""))
	if f != "":
		_net_do("ev_dflag", [f, true])


func _dyn_interact(i: int) -> void:
	var sp: Dictionary = STAGES[stage]["spots"][i]
	var need := String(sp.get("need", ""))
	if need != "" and not bool(dflags.get(need, false)):
		_toast(String(sp.get("needm", "Henüz değil.")), 4.0)
		return
	match String(sp.get("kind", "doc")):
		"choice":
			_open_choice(i)
		"seq":
			_dyn_seq(i)
		"code":
			_open_code(i)
		_:
			if sp.has("doc"):
				_show_doc(String(sp.get("title", sp["t"])), String(sp["doc"]))
			else:
				_toast(String(sp["t"]), 3.0)
			_dyn_done(i)
	_update_hud()


func _open_choice(i: int) -> void:
	var sp: Dictionary = STAGES[stage]["spots"][i]
	var cfg: Dictionary = STAGES[stage]["choices"][sp["ref"]]
	choice_title.text = String(sp["t"])
	choice_q.text = String(cfg["q"])
	for c in choice_box.get_children():
		c.queue_free()
	choice_edit.visible = false
	var opts: Array = cfg["opts"]
	for n in range(opts.size()):
		choice_box.add_child(_btn(String(opts[n]), func(): _choice_pick(i, n), 740))
	_set_modal("choice")


func _choice_pick(i: int, n: int) -> void:
	var sp: Dictionary = STAGES[stage]["spots"][i]
	var cfg: Dictionary = STAGES[stage]["choices"][sp["ref"]]
	var ok := int(cfg["ok"])
	_set_modal("")
	if ok == -1 or n == ok:
		_beep("ok")
		_net_do("ev_dflag", [cfg["flag"], true])
		_dyn_done(i)
		_show_doc(String(sp["t"]), String(cfg["okmsg"]))
	else:
		_beep("no")
		_toast(String(cfg["badmsg"]), 6.0)
	_update_hud()


func _open_code(i: int) -> void:
	var sp: Dictionary = STAGES[stage]["spots"][i]
	var cfg: Dictionary = STAGES[stage]["codes"][sp["ref"]]
	choice_title.text = String(sp["t"])
	choice_q.text = "%d haneli kombinasyonu gir (ör. 12-03-09 → 120309)." % int(cfg["n"])
	for c in choice_box.get_children():
		c.queue_free()
	choice_edit.text = ""
	choice_edit.placeholder_text = "Kombinasyon"
	choice_edit.visible = true
	choice_box.add_child(_btn("Dene", func(): _code_submit(i, choice_edit.text), 300))
	_set_modal("choice")
	choice_edit.grab_focus()


func _code_submit(i: int, txt: String) -> void:
	var sp: Dictionary = STAGES[stage]["spots"][i]
	var cfg: Dictionary = STAGES[stage]["codes"][sp["ref"]]
	var ok: bool = txt.strip_edges().replace("-", "") == String(cfg["sol"])
	_set_modal("")
	choice_edit.visible = false
	if ok:
		_beep("ok")
		_net_do("ev_dflag", [cfg["flag"], true])
		_dyn_done(i)
		_toast(String(cfg["okmsg"]), 6.0)
	else:
		_beep("no")
		_toast(String(cfg["badmsg"]), 6.0)
	_update_hud()


func _dyn_seq(i: int) -> void:
	var spots: Array = STAGES[stage]["spots"]
	var sp: Dictionary = spots[i]
	var ref := String(sp["ref"])
	var cfg: Dictionary = STAGES[stage]["seqs"][ref]
	if bool(dflags.get(String(cfg["flag"]), false)):
		_toast("Kapı zaten açık.", 2.5)
		return
	var n := 0
	for j in range(i):
		if String(spots[j].get("kind", "")) == "seq" and String(spots[j].get("ref", "")) == ref:
			n += 1
	var arr: Array = dseq.get(ref, [])
	arr.append(n)
	dseq[ref] = arr
	sfx.stream = _tone(float(cfg["tones"][n]), 0.3)
	sfx.play()
	var sol: Array = cfg["sol"]
	if arr.size() < sol.size():
		_toast("%s (%d / %d)" % [cfg["names"][n], arr.size(), sol.size()], 2.0)
		return
	dseq[ref] = []
	var ok := true
	for k in range(sol.size()):
		if int(arr[k]) != int(sol[k]):
			ok = false
	if ok:
		_beep("ok")
		_net_do("ev_dflag", [cfg["flag"], true])
		_dyn_done(i)
		_toast(String(cfg["okmsg"]), 6.0)
	else:
		_beep("no")
		_toast(String(cfg["badmsg"]), 4.0)


# ------------------------------------------------------------ Final
func _fade(c: Color, target_a: float, secs: float) -> void:
	(trans_panel as ColorRect).color = c
	trans_label.text = ""
	trans_panel.visible = true
	var tw := create_tween()
	tw.tween_property(trans_panel, "modulate:a", target_a, secs)
	await tw.finished


func _play_fall_then_final() -> void:
	var my := run_id
	phase = Phase.END
	_set_modal("")
	trans_panel.modulate.a = 0.0
	await _fade(Color(0, 0, 0, 1), 1.0, 2.6)
	if my != run_id:
		return
	_start(stage + 1)


var fsub: RichTextLabel


func _sub(who: String, text: String, secs: float) -> void:
	if fsub == null:
		fsub = RichTextLabel.new()
		fsub.bbcode_enabled = true
		fsub.fit_content = true
		fsub.scroll_active = false
		fsub.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fsub.add_theme_font_size_override("normal_font_size", 26)
		fsub.add_theme_font_size_override("bold_font_size", 26)
		fsub.add_theme_color_override("default_color", Color(1, 0.97, 0.88))
		fsub.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		fsub.offset_left = 120.0
		fsub.offset_right = -120.0
		fsub.offset_top = -150.0
		fsub.offset_bottom = -80.0
		ui.add_child(fsub)
	fsub.text = "[center][b]%s:[/b] %s[/center]" % [who, text]
	await get_tree().create_timer(secs).timeout


func _play_final() -> void:
	var my := run_id
	phase = Phase.END
	_cine_begin("Final")
	cine_mark.text = "GEÇİCİ MANKEN — gerçek karakter modeli henüz yok"
	hud_root.visible = false
	sub_until = 0.0
	sub_label.text = ""
	(trans_panel as ColorRect).color = Color(0, 0, 0, 1)
	trans_label.text = ""
	trans_panel.modulate.a = 1.0
	trans_panel.visible = true
	var mo: Vector3 = dyn.origin_of("mezarlik")
	var fo: Vector3 = dyn.origin_of("final")
	var kael: Node3D = mans[1]
	kael.visible = false
	var staff := ManScript.new()
	level.add_child(staff)
	staff.setup(2)
	staff.visible = false
	var nurse := ManScript.new()
	level.add_child(nurse)
	nurse.setup(3)
	nurse.visible = false
	# 1) mezarlik: kamera tasin yanindan yukari cekilir
	cam_ext.position = mo + Vector3(1.5, 0.9, -3.0)
	cam_ext.look_at(mo + Vector3(1.5, 0.5, -4.5))
	amb.stop()
	var tw := create_tween()
	tw.tween_property(trans_panel, "modulate:a", 0.0, 1.5)
	await tw.finished
	if my != run_id:
		return
	var up := create_tween().set_parallel(true)
	up.tween_property(cam_ext, "position", mo + Vector3(1.5, 9.0, -1.0), 5.0)
	await get_tree().create_timer(3.4).timeout
	if my != run_id:
		return
	cam_ext.look_at(mo + Vector3(1.5, 0.0, -4.5))
	await _fade(Color(0.92, 0.94, 0.96, 1), 1.0, 1.6)
	if my != run_id:
		return
	up.kill()
	# 2) oda: floresan cizirtisi, Kael sandalyede
	amb.stream = tones["hum0"]
	amb.volume_db = -22.0
	amb.play()
	kael.seated = true
	kael.position = fo + Vector3(0.3, -0.47, -2.2)
	kael.rotation_degrees.y = 0
	kael.walking = false
	kael.phone_pose = false
	kael.visible = true
	cam_ext.position = fo + Vector3(1.6, 1.5, 1.2)
	cam_ext.look_at(fo + Vector3(0.3, 1.0, -2.2))
	var tw2 := create_tween()
	tw2.tween_property(trans_panel, "modulate:a", 0.0, 2.0)
	await tw2.finished
	if my != run_id:
		return
	var dolly := create_tween()
	dolly.tween_property(cam_ext, "position", fo + Vector3(1.0, 1.4, 0.2), 6.0)
	await get_tree().create_timer(4.5).timeout
	if my != run_id:
		return
	staff.position = fo + Vector3(-1.2, 0.0, 2.2)
	staff.rotation_degrees.y = 25
	staff.visible = true
	await _sub("Görevli", "Kael? Yine uzun zamandır aynı noktaya bakıyorsun.", 4.0)
	if my != run_id:
		return
	fsub.text = ""
	nurse.position = fo + Vector3(1.0, 0.0, -1.3)
	nurse.rotation_degrees.y = 200
	nurse.visible = true
	await _sub("Hemşire", "Kael… Veyra diye biriyle yine mi konuştun?", 4.0)
	if my != run_id:
		return
	# yuze yaklasma: Kael'e on taraftan
	dolly.kill()
	nurse.visible = false
	staff.visible = false
	kael.rotation_degrees.y = 180
	cam_ext.position = fo + Vector3(0.3, 1.25, -0.9)
	cam_ext.look_at(fo + Vector3(0.3, 1.15, -2.2))
	var close := create_tween()
	close.tween_property(cam_ext, "position", fo + Vector3(0.3, 1.2, -1.55), 5.0)
	await _sub("Kael", "Bu sefer gerçekten bulmuştum onu…", 5.0)
	if my != run_id:
		return
	fsub.text = ""
	amb.stop()
	await _fade(Color(0, 0, 0, 1), 1.0, 2.5)
	await get_tree().create_timer(2.0).timeout
	if my != run_id:
		return
	staff.queue_free()
	nurse.queue_free()
	kael.seated = false
	kael.position.y = 0.0
	trans_panel.modulate.a = 1.0
	_to_menu("Oyun bitti. Bölüm 9–20 ve Final prototipi tamamlandı.")
	trans_panel.modulate.a = 1.0
	trans_panel.visible = false


# ------------------------------------------------------------ otomatik testler
func _shot(shot_name: String) -> void:
	if shots_dir == "" or DisplayServer.get_name() == "headless":
		return
	DirAccess.make_dir_recursive_absolute(shots_dir)
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(shots_dir.path_join(shot_name + ".png"))


func _stand(r: int, pos: Vector3, yaw: float, pitch: float) -> void:
	saved_pos[r] = pos
	saved_yaw[r] = yaw
	saved_pitch[r] = pitch


func _wait_for(cond: Callable, timeout: float = 30.0) -> bool:
	var t := 0.0
	while t < timeout:
		if cond.call():
			return true
		await get_tree().create_timer(0.2).timeout
		t += 0.2
	return false


func _auto_call_turn(is_host: bool) -> void:
	# net testi: her taraf kendi satirlarini soyler
	while call_idx < CALL.size():
		var i := call_idx
		var mine: bool = int(CALL[i]["s"]) == role
		if mine and _gate_ok(i):
			if CALL[i].get("sp", "") == "describe":
				_veyra_describe(["tri", "ring", "bar"])
			elif CALL[i].get("sp", "") == "tiles":
				_veyra_tiles(11, 3)
			else:
				_net_do("ev_call_say", [i, _call_text(i)])
			await get_tree().create_timer(0.5).timeout
			continue
		if mine and not _gate_ok(i):
			for gid in STAGES[stage]["auto_gate"].get(CALL[i]["gate"], []):
				_interact(gid)
				_set_modal("")
		await get_tree().create_timer(0.3).timeout
		if Time.get_ticks_msec() / 1000.0 < noise_until:
			await get_tree().create_timer(2.6).timeout


func _autotest() -> void:
	await get_tree().create_timer(0.8).timeout
	await _shot("00_menu")
	_start_local()
	await get_tree().create_timer(1.4).timeout
	await _shot("01_cine_acilis")
	await get_tree().create_timer(2.6).timeout
	print("TEST acilis cine bitti: in_cine=", in_cine)
	await _shot("02_koridor_fp")
	var p0: Vector3 = player.position
	Input.action_press("move_forward")
	await get_tree().create_timer(0.6).timeout
	Input.action_release("move_forward")
	print("TEST hareket: z ", p0.z, " -> ", player.position.z)
	_stand(0, Vector3(0, 0.02, -9.4), 0.0, -0.1)
	_enter_role()
	await get_tree().process_frame
	_interact("label")
	_interact("btn_1")
	_stand(0, Vector3(-1.0, 0.02, -5.0), 0.5, -0.05)
	_enter_role()
	await _shot("03_veyra_arsiv_raflar")
	_switch_role()
	_stand(1, Vector3(0, 0.02, -9.4), 0.0, -0.1)
	_enter_role()
	await get_tree().process_frame
	_interact("label")
	_interact("btn_1")
	_interact("note")
	_set_modal("")
	_open_phone()
	await _shot("04_telefon_mesajlar")
	_set_modal("")
	_try_start_hat()
	await get_tree().create_timer(3.4).timeout
	_interact("phone")
	await get_tree().create_timer(1.2).timeout
	await _shot("05_cine_hat")
	await get_tree().create_timer(2.4).timeout
	print("TEST baglandi: ", call_state)
	_switch_role()
	_interact("phone")
	await get_tree().create_timer(3.5).timeout
	print("TEST iki taraf: ", call_state, " picked=", picked)
	# gorusme: yerel testte F her konusan icin calisir
	var guard := 0
	while call_idx < CALL.size() and guard < 80:
		guard += 1
		var i := call_idx
		if not _gate_ok(i):
			if i == 10:
				role = 1
				_enter_role()
				_stand(1, Vector3(0, 0.02, -9.4), 0.0, -0.1)
				_enter_role()
				_interact("btn_1")
				_interact("btn_2")
				_interact("btn_0")
				await get_tree().create_timer(1.8).timeout
				await _shot("06_dolap_acik_ve_cagri")
			elif i == 12:
				_interact("doc")
				await _shot("07_belge")
				_set_modal("")
			continue
		if CALL[i].get("sp", "") == "describe":
			_veyra_describe(["tri", "ring", "bar"])
		else:
			_press_f()
		if i == 6:
			await _shot("08_cagri_altyazi")
		await get_tree().create_timer(0.2).timeout
		if Time.get_ticks_msec() / 1000.0 < noise_until:
			await _shot("09_hat_parazit")
			await get_tree().create_timer(2.6).timeout
	print("TEST gorusme bitti: state=", call_state, " idx=", call_idx, " door=", door_open)
	_open_phone()
	phone_tab = "log"
	_render_phone()
	await _shot("10_cagri_kayitlari")
	_set_modal("")
	_switch_role()
	_press_f()
	await _shot("11_bitis")
	print("AUTOTEST 9A OK phase=", phase, " defter=", defter.size())
	if "--autotest-all" in OS.get_cmdline_user_args():
		await _autotest_stage(1)
		await _autotest_stage(2)
		for st in range(3, STAGES.size() - 1):
			await _autotest_dyn(st)
			if st == STAGES.size() - 2:
				await _wait_for(func(): return phase == Phase.MENU, 90.0)
				print("TEST final bitti: phase=", phase)
		print("AUTOTEST ALL OK defter=", defter.size())
	get_tree().quit()


func _view(r: int, pos: Vector3, yaw: float, pitch: float, shot_name: String) -> void:
	role = r
	_stand(r, pos, yaw, pitch)
	_enter_role()
	_set_modal("")
	await get_tree().create_timer(0.25).timeout
	await _shot(shot_name)


func _autotest_shots() -> void:
	# Gorsel kontrol: yeni mekanlar (9B hemsire duvari, Oda 214, 9C personel kapisi ve indeks cekmecesi)
	await get_tree().create_timer(0.8).timeout
	await _shot("s00_menu")
	_start_local(1)
	await _wait_for(func(): return not in_cine, 10.0)
	var wall := Vector3(-0.2, 0.02, 3.4)
	await _view(0, wall, -PI / 2.0, 0.22, "s01_9b_y0_saat")
	_interact("clock")
	await get_tree().create_timer(0.8).timeout
	await _view(0, wall, -PI / 2.0, 0.22, "s02_9b_y0_anahtar")
	await _view(1, wall, -PI / 2.0, 0.22, "s03_9b_y1_pano")
	_interact("clock")
	await get_tree().create_timer(0.8).timeout
	await _view(1, wall, -PI / 2.0, 0.22, "s04_9b_y1_kanca_ok")
	await _view(1, Vector3(-0.8, 0.02, -0.3), PI / 2.0, 0.0, "s05_9b_214_kapi")
	await _view(1, level.ROOM_C + Vector3(0, 0.02, 0.9), 0.0, 0.0, "s06_oda214_pencere")
	await _view(1, level.ROOM_C + Vector3(0.2, 0.02, 0.3), -PI / 2.0, 0.0, "s07_oda214_dolap")
	_show_doc("Dolabın arka tahtası — Not-1", "Arka tahta gevşekti.\n\n" + LETTER)
	await _shot("s08_mektup")
	_set_modal("picker2")
	await _shot("s09_picker2")
	_start_local(2)
	await _wait_for(func(): return not in_cine, 10.0)
	await _view(0, Vector3(-0.2, 0.02, 1.0), -PI / 2.0, 0.0, "s10_9c_personel_kapi")
	_interact("listen")
	await _shot("s11_9c_dinle")
	await _view(1, Vector3(-2.0, 0.02, -9.6), 0.0, -0.35, "s12_9c_indeks")
	phase = Phase.END
	ev_finish([])
	await _shot("s13_bitis_sonraki")
	print("SHOTS OK")
	get_tree().quit()


func _autotest_ping() -> void:
	await get_tree().create_timer(0.8).timeout
	var addr := _saved_server()
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--addr="):
			addr = a.substr(7)
	print("PING hedef: ", addr)
	_connect_server(addr)
	var ok: bool = await _wait_for(func(): return relay and modal == "lobby", 12.0)
	print("PING sunucuya baglandi: ", ok)
	if ok:
		await get_tree().create_timer(1.0).timeout
		print("PING oda listesi: ", lobby_rooms)
	get_tree().quit(0 if ok else 1)


func _autotest_shots2() -> void:
	await get_tree().create_timer(0.8).timeout
	var views := [
		[3, 1, "arsiv", Vector3(0, 0, -1.0), -1.4, "d10_arsiv"],
		[4, 1, "koridor", Vector3(0, 0, 0.0), -PI / 2.0, "d11_koridor_tus"],
		[8, 1, "terapi", Vector3(0, 0, 1.0), 0.0, "d16_terapi"],
		[8, 1, "nuray", Vector3(0, 0, 1.0), 0.0, "d16_nuray"],
		[10, 1, "hhodasi", Vector3(0, 0, 1.0), 0.0, "d18_hhodasi"],
		[9, 1, "k2", Vector3(0, 0, 1.0), 0.0, "d17_k2"],
		[13, 1, "mezarlik", Vector3(0, 0, 1.0), 0.0, "d20_mezarlik"],
	]
	for v in views:
		_start_local(v[0])
		await get_tree().create_timer(0.3).timeout
		_stand(v[1], dyn.spawn(v[2]) + v[3], v[4], -0.05)
		role = v[1]
		_enter_role()
		_set_modal("")
		await get_tree().create_timer(0.4).timeout
		await _shot(v[5])
	_start_local(5)
	await get_tree().create_timer(0.3).timeout
	_open_locs()
	await _shot("d_mekan_sec")
	_start_local(STAGES.size() - 1)
	await get_tree().create_timer(2.0).timeout
	await _shot("f1_mezarlik")
	await get_tree().create_timer(4.5).timeout
	await _shot("f2_yukselis")
	await get_tree().create_timer(5.0).timeout
	await _shot("f3_oda")
	await get_tree().create_timer(5.0).timeout
	await _shot("f4_gorevli")
	await get_tree().create_timer(4.0).timeout
	await _shot("f5_kael_yakin")
	print("SHOTS2 OK")
	get_tree().quit()


func _autotest_stage(st: int) -> void:
	# 9B/9C: gorevleri yap, Hat'a gec, gorusmeyi bitir (gate eylemleri STAGES.auto_gate'ten)
	_set_modal("")
	_start(st)
	await _wait_for(func(): return not in_cine, 10.0)
	for r in range(2):
		role = r
		_enter_role()
		for id in STAGES[st]["auto_faz1"][r]:
			_interact(id)
			_set_modal("")
	print("TEST ", STAGES[st]["id"], " faz1 hazir: ", _ready_role(0), " ", _ready_role(1))
	_try_start_hat()
	await _wait_for(func(): return phase == Phase.HAT and modal == "", 10.0)
	for r in range(2):
		role = r
		_enter_role()
		_interact("phone")
		await _wait_for(func(): return not in_cine, 10.0)
	print("TEST ", STAGES[st]["id"], " hat: ", call_state)
	var guard := 0
	while call_idx < CALL.size() and guard < 200:
		guard += 1
		var i := call_idx
		if not _gate_ok(i):
			role = 1
			_enter_role()
			for id in STAGES[st]["auto_gate"].get(CALL[i]["gate"], []):
				_interact(id)
				_set_modal("")
			continue
		var sp: String = CALL[i].get("sp", "")
		if sp == "describe":
			_veyra_describe(["tri", "ring", "bar"])
		elif sp == "tiles":
			_veyra_tiles(11, 3)
		else:
			_press_f()
		await get_tree().create_timer(0.1).timeout
		if Time.get_ticks_msec() / 1000.0 < noise_until:
			await get_tree().create_timer(2.6).timeout
	print("TEST ", STAGES[st]["id"], " gorusme: state=", call_state, " idx=", call_idx, "/", CALL.size(), " key=", key_found, " room=", room_open, " letter=", letter_read, " card=", card_open)
	role = 0
	_enter_role()
	_press_f()
	print("TEST ", STAGES[st]["id"], " bitis phase=", phase, " desc_ok=", describe_correct, " attempts=", attempts)


func _auto_solve(i: int) -> void:
	# bir etkilesim noktasini dogru girdiyle coz (test)
	var sp: Dictionary = STAGES[stage]["spots"][i]
	match String(sp.get("kind", "doc")):
		"choice":
			var cfg: Dictionary = STAGES[stage]["choices"][sp["ref"]]
			_choice_pick(i, maxi(0, int(cfg["ok"])))
		"code":
			_code_submit(i, String(STAGES[stage]["codes"][sp["ref"]]["sol"]))
		"seq":
			var ref := String(sp["ref"])
			var sol: Array = STAGES[stage]["seqs"][ref]["sol"]
			var spots: Array = STAGES[stage]["spots"]
			for k in sol:
				var cnt := 0
				for j in range(spots.size()):
					if String(spots[j].get("kind", "")) == "seq" and String(spots[j].get("ref", "")) == ref:
						if cnt == int(k):
							_dyn_interact(j)
							break
						cnt += 1
		_:
			_dyn_interact(i)
	_set_modal("")


func _auto_flag(flag: String) -> void:
	var spots: Array = STAGES[stage]["spots"]
	for i in range(spots.size()):
		var sp: Dictionary = spots[i]
		var f := String(sp.get("flag", ""))
		var k := String(sp.get("kind", "doc"))
		if k == "choice":
			f = String(STAGES[stage]["choices"][sp["ref"]]["flag"])
		elif k == "code":
			f = String(STAGES[stage]["codes"][sp["ref"]]["flag"])
		elif k == "seq":
			f = String(STAGES[stage]["seqs"][sp["ref"]]["flag"])
		if f == flag:
			role = int(sp.get("role", 1)) if int(sp.get("role", 1)) >= 0 else 1
			_enter_role()
			_auto_solve(i)
			return


func _autotest_dyn(st: int) -> void:
	_set_modal("")
	_start(st)
	await get_tree().create_timer(0.2).timeout
	var d: Dictionary = STAGES[st]
	var spots: Array = d["spots"]
	var bad := 0
	for r in range(2):
		role = r
		_enter_role()
		for t in d["tasks"][r]:
			var found := false
			for i in range(spots.size()):
				var sp: Dictionary = spots[i]
				if String(sp.get("mark", "")) == t[0] and (int(sp.get("role", -1)) == r or int(sp.get("role", -1)) == -1):
					found = true
					if String(sp.get("ph", "any")) != "any":
						bad += 1
					_auto_solve(i)
					break
			if not found:
				bad += 1
				print("  !! gorev noktasi yok: ", t[0])
	print("TEST ", d["id"], " faz1 hazir: ", _ready_role(0), " ", _ready_role(1), " sorun=", bad)
	if bool(d.get("no_hat", false)):
		_try_start_hat()
		print("TEST ", d["id"], " bitis phase=", phase)
		return
	_try_start_hat()
	await _wait_for(func(): return phase == Phase.HAT and modal == "", 10.0)
	for r in range(2):
		role = r
		_enter_role()
		_interact("phone")
		await get_tree().create_timer(0.1).timeout
	var guard := 0
	while call_idx < CALL.size() and guard < 300:
		guard += 1
		var i := call_idx
		if not _gate_ok(i):
			_auto_flag(String(CALL[i]["gate"]))
			continue
		role = int(CALL[i]["s"])
		_press_f()
		await get_tree().create_timer(0.05).timeout
		if Time.get_ticks_msec() / 1000.0 < noise_until:
			await get_tree().create_timer(2.5).timeout
	print("TEST ", d["id"], " gorusme: state=", call_state, " idx=", call_idx, "/", CALL.size())
	role = 0
	_enter_role()
	_press_f()
	if post:
		for i in range(spots.size()):
			if String(spots[i].get("ph", "any")) == "after":
				role = int(spots[i].get("role", 1))
				_enter_role()
				_auto_solve(i)
		_try_start_hat()
	print("TEST ", d["id"], " bitis phase=", phase, " post=", post)


func _autotest_net(is_host: bool) -> void:
	await get_tree().create_timer(0.8).timeout
	var tag := "host" if is_host else "client"
	var lobby_mode: bool = "--lobby" in OS.get_cmdline_user_args()
	if lobby_mode:
		if not is_host:
			await get_tree().create_timer(3.0).timeout
		_connect_server("127.0.0.1")
		var up: bool = await _wait_for(func(): return relay and modal == "lobby", 15.0)
		print("NET[", tag, "] lobiye girdi=", up)
		if is_host:
			role_opt.selected = 0
			_lobby_create()
		else:
			var got: bool = await _wait_for(func(): return lobby_rooms.size() > 0, 15.0)
			print("NET[", tag, "] oda listesinde: ", lobby_rooms.size(), " -> ", lobby_rooms)
			if got:
				_lobby_join(int(lobby_rooms[0]["id"]))
	elif is_host:
		_host()
	else:
		await get_tree().create_timer(1.5).timeout
		_join("127.0.0.1")
	var ok: bool = await _wait_for(func(): return phase == Phase.FAZ1, 20.0)
	print("NET[", tag, "] baglandi=", ok, " role=", role)
	if not ok:
		get_tree().quit(1)
		return
	await _wait_for(func(): return not in_cine, 15.0)
	_stand(role, Vector3(0, 0.02, -9.4), 0.0, -0.1)
	_enter_role()
	await get_tree().process_frame
	_interact("label")
	_interact("btn_1")
	if role == 1:
		_interact("note")
		_set_modal("")
	ok = await _wait_for(func(): return _ready_role(0) and _ready_role(1), 25.0)
	print("NET[", tag, "] iki rol hazir=", ok)
	if is_host:
		_try_start_hat()
	ok = await _wait_for(func(): return phase == Phase.HAT and modal == "", 20.0)
	_interact("phone")
	ok = await _wait_for(func(): return call_state == "connected", 20.0)
	print("NET[", tag, "] hat baglandi=", ok)
	await _wait_for(func(): return not in_cine, 10.0)
	_net_do("ev_chat", [role, "test mesaji " + tag])
	await _auto_call_turn(is_host)
	print("NET[", tag, "] gorusme bitti idx=", call_idx, " door=", door_open, " doc=", doc_read, " chat=", chat_log.size())
	await _shot("net_%s_cagri" % tag)
	if is_host:
		_press_f()
	ok = await _wait_for(func(): return phase == Phase.END, 20.0)
	print("NET[", tag, "] bitis=", ok, " attempts=", attempts, " first_try=", first_try_ok)
	await get_tree().create_timer(1.0).timeout
	get_tree().quit()
