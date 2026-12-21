extends Node3D
## Bolum 10-20 + Final dunyasi: ilkel geometriden odalar (yeni model/karakter yok) ve veri tablosundan (data/stages_more.json)
## uretilen etkilesim noktalari. Odalar ana hastane haritasindan uzakta, her biri kendi koordinat orijininde durur.

const ORIGIN := Vector3(300.0, 0.0, 300.0)
const H := 3.0

# hx: yari genislik; z0..z1: oda uzunlugu; ph: Hat telefonu yeri (oda koordinati)
const LOCS := {
	"koridor": {"n": "Arşiv koridoru", "hx": 1.5, "z0": -9.0, "z1": 9.0, "wall": Color(0.7, 0.76, 0.74), "floor": Color(0.42, 0.46, 0.45), "light": Color(0.85, 0.95, 1.0), "ph": Vector3(1.3, 1.25, -7.4)},
	"arsiv": {"n": "Arşiv", "hx": 5.0, "z0": -12.0, "z1": 0.0, "wall": Color(0.62, 0.6, 0.52), "floor": Color(0.36, 0.34, 0.3), "light": Color(1.0, 0.9, 0.72)},
	"kose": {"n": "Dinlenme köşesi", "hx": 3.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.66, 0.7, 0.66), "floor": Color(0.4, 0.38, 0.34), "light": Color(1.0, 0.92, 0.78), "ph": Vector3(0.0, 1.25, -4.6)},
	"r212": {"n": "Oda 212", "hx": 4.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.72, 0.7, 0.62), "floor": Color(0.4, 0.34, 0.28), "light": Color(1.0, 0.9, 0.7)},
	"r214": {"n": "Oda 214 / dinlenme köşesi (Yıl 0)", "hx": 4.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.74, 0.72, 0.66), "floor": Color(0.42, 0.37, 0.3), "light": Color(1.0, 0.92, 0.75)},
	"r216": {"n": "Oda 216", "hx": 3.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.55, 0.56, 0.52), "floor": Color(0.3, 0.28, 0.26), "light": Color(0.9, 0.9, 0.85)},
	"mutfak": {"n": "Mutfak", "hx": 4.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.82, 0.84, 0.82), "floor": Color(0.5, 0.52, 0.5), "light": Color(1.0, 1.0, 0.95)},
	"terapi": {"n": "Terapi odası (1. kat)", "hx": 4.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.76, 0.74, 0.68), "floor": Color(0.44, 0.4, 0.34), "light": Color(1.0, 0.94, 0.8)},
	"nuray": {"n": "Başhemşire odası", "hx": 4.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.78, 0.7, 0.66), "floor": Color(0.42, 0.34, 0.3), "light": Color(1.0, 0.88, 0.72)},
	"cemal": {"n": "İdari müdür odası", "hx": 3.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.7, 0.68, 0.62), "floor": Color(0.34, 0.3, 0.28), "light": Color(1.0, 0.93, 0.8)},
	"hhodasi": {"n": "Başhekim odası", "hx": 4.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.5, 0.42, 0.36), "floor": Color(0.26, 0.2, 0.17), "light": Color(1.0, 0.82, 0.6)},
	"giris": {"n": "Hastane girişi", "hx": 5.0, "z0": -7.0, "z1": 3.0, "wall": Color(0.78, 0.8, 0.8), "floor": Color(0.5, 0.52, 0.52), "light": Color(0.95, 0.98, 1.0)},
	"k2": {"n": "K2 laboratuvarı (bodrum)", "hx": 5.0, "z0": -7.0, "z1": 3.0, "wall": Color(0.82, 0.88, 0.9), "floor": Color(0.55, 0.6, 0.62), "light": Color(0.8, 0.92, 1.0)},
	"mezarlik": {"n": "Kimsesizler Mezarlığı", "hx": 6.0, "z0": -9.0, "z1": 3.0, "wall": Color(0.3, 0.3, 0.28), "floor": Color(0.12, 0.14, 0.1), "light": Color(0.5, 0.6, 0.8), "open": true, "ph": Vector3(0.0, 1.0, -1.5)},
	"final": {"n": "Oda", "hx": 3.0, "z0": -5.0, "z1": 3.0, "wall": Color(0.78, 0.74, 0.64), "floor": Color(0.55, 0.52, 0.46), "light": Color(0.95, 0.97, 1.0)},
}

var order: Array = []
var spot_nodes: Array = []     # [{body, mesh, label}]
var phone_nodes: Array = []
var spots_data: Array = []


func _mat(c: Color, emis: float = 0.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	if emis > 0.0:
		m.emission_enabled = true
		m.emission = c
		m.emission_energy_multiplier = emis
	return m


func _box(parent: Node, size: Vector3, pos: Vector3, mat: Material, solid: bool = true) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.material_override = mat
	mi.position = pos
	parent.add_child(mi)
	if solid:
		var sb := StaticBody3D.new()
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = size
		cs.shape = bs
		sb.add_child(cs)
		mi.add_child(sb)
	return mi


func _text(parent: Node, t: String, pos: Vector3, px: float, col: Color, billboard: bool = true) -> Label3D:
	var l := Label3D.new()
	l.text = t
	l.pixel_size = px
	l.font_size = 32
	l.modulate = col
	l.outline_size = 8
	l.position = pos
	if billboard:
		l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.no_depth_test = true
	parent.add_child(l)
	return l


func origin_of(loc: String) -> Vector3:
	return ORIGIN + Vector3(order.find(loc) * 40.0, 0.0, 0.0)


func spawn(loc: String) -> Vector3:
	var d: Dictionary = LOCS[loc]
	return origin_of(loc) + Vector3(0.0, 0.02, float(d["z1"]) - 1.0)


func loc_name(loc: String) -> String:
	return String(LOCS[loc]["n"])


func build() -> void:
	order = LOCS.keys()
	for loc in order:
		_room(loc)


func _room(loc: String) -> void:
	var d: Dictionary = LOCS[loc]
	var o := origin_of(loc)
	var hx: float = d["hx"]
	var z0: float = d["z0"]
	var z1: float = d["z1"]
	var len_z := z1 - z0
	var mid := (z0 + z1) * 0.5
	var root := Node3D.new()
	root.name = "Room_" + loc
	root.position = o
	add_child(root)
	var wall_m := _mat(d["wall"])
	var floor_m := _mat(d["floor"])
	_box(root, Vector3(hx * 2.0 + 0.4, 0.2, len_z + 0.4), Vector3(0, -0.1, mid), floor_m)
	if not d.get("open", false):
		_box(root, Vector3(hx * 2.0 + 0.4, 0.2, len_z + 0.4), Vector3(0, H + 0.1, mid), _mat(Color(0.8, 0.8, 0.78)))
	else:
		_box(root, Vector3(hx * 2.0 + 0.4, 0.2, len_z + 0.4), Vector3(0, H + 6.0, mid), _mat(Color(0.05, 0.06, 0.1)), false)
	var wh: float = H if not d.get("open", false) else 1.2
	_box(root, Vector3(0.2, wh, len_z + 0.4), Vector3(-hx - 0.1, wh * 0.5, mid), wall_m)
	_box(root, Vector3(0.2, wh, len_z + 0.4), Vector3(hx + 0.1, wh * 0.5, mid), wall_m)
	_box(root, Vector3(hx * 2.0 + 0.4, wh, 0.2), Vector3(0, wh * 0.5, z0 - 0.1), wall_m)
	_box(root, Vector3(hx * 2.0 + 0.4, wh, 0.2), Vector3(0, wh * 0.5, z1 + 0.1), wall_m)
	var light := OmniLight3D.new()
	light.position = Vector3(0, H - 0.4, mid)
	light.omni_range = maxf(len_z, hx * 2.0) * 1.1
	light.light_energy = 1.1 if not d.get("open", false) else 0.5
	light.light_color = d["light"]
	root.add_child(light)
	if len_z > 12.0:
		var l2 := OmniLight3D.new()
		l2.position = Vector3(0, H - 0.4, z0 + 3.0)
		l2.omni_range = 9.0
		l2.light_energy = 0.9
		l2.light_color = d["light"]
		root.add_child(l2)
		var l3 := OmniLight3D.new()
		l3.position = Vector3(0, H - 0.4, z1 - 3.0)
		l3.omni_range = 9.0
		l3.light_energy = 0.9
		l3.light_color = d["light"]
		root.add_child(l3)
	_text(root, String(d["n"]).to_upper(), Vector3(0, H - 0.5, z0 + 0.3), 0.006, Color(0.95, 0.9, 0.7, 0.8), false)
	_decor(root, loc, d)


func _decor(root: Node3D, loc: String, d: Dictionary) -> void:
	var z0: float = d["z0"]
	var z1: float = d["z1"]
	var hx: float = d["hx"]
	var wood := _mat(Color(0.35, 0.24, 0.16))
	var white := _mat(Color(0.85, 0.85, 0.82))
	match loc:
		"r212", "r214", "r216", "final":
			_box(root, Vector3(1.0, 0.5, 2.0), Vector3(-hx + 0.7, 0.25, z0 + 1.3), white)       # yatak
			_box(root, Vector3(0.6, 0.08, 0.6), Vector3(-hx + 0.4, 0.5, z0 + 0.5), _mat(Color(0.9, 0.9, 0.9)), false)   # yastik
			_box(root, Vector3(1.0, 0.7, 0.5), Vector3(hx - 0.8, 0.35, z0 + 0.6), wood)          # masa/komodin
			# pencere (agac siluet + su deposu), arka duvar
			_box(root, Vector3(1.8, 1.3, 0.05), Vector3(0.0, 1.6, z0 + 0.03), _mat(Color(0.55, 0.7, 0.85), 0.9), false)
			_box(root, Vector3(0.18, 1.2, 0.04), Vector3(-0.35, 1.5, z0 + 0.07), _mat(Color(0.1, 0.1, 0.08)), false)
			_box(root, Vector3(0.9, 0.5, 0.04), Vector3(-0.35, 1.95, z0 + 0.07), _mat(Color(0.12, 0.2, 0.12)), false)
			_box(root, Vector3(0.18, 0.5, 0.04), Vector3(0.6, 1.35, z0 + 0.07), _mat(Color(0.25, 0.27, 0.3)), false)
			_box(root, Vector3(0.4, 0.22, 0.04), Vector3(0.6, 1.65, z0 + 0.07), _mat(Color(0.25, 0.27, 0.3)), false)
			if loc == "final":
				_box(root, Vector3(0.5, 0.45, 0.5), Vector3(0.3, 0.225, -2.2), _mat(Color(0.3, 0.3, 0.32)))      # sandalye
				_box(root, Vector3(0.14, 0.12, 0.14), Vector3(hx - 0.9, 0.76, z0 + 0.55), _mat(Color(0.95, 0.95, 0.95)), false)  # bardak (dolu)
				_box(root, Vector3(0.14, 0.12, 0.14), Vector3(hx - 0.6, 0.76, z0 + 0.55), _mat(Color(0.9, 0.9, 0.92)), false)   # bardak (bos)
				_text(root, "16.40", Vector3(-1.5, 2.2, z0 + 0.1), 0.004, Color(0.9, 0.9, 0.85), false)
			if loc == "r212":
				_box(root, Vector3(0.3, 0.3, 0.3), Vector3(hx - 0.5, 0.15, z0 + 1.6), _mat(Color(0.5, 0.25, 0.15)))  # saksi
		"hhodasi":
			_box(root, Vector3(2.2, 0.8, 1.0), Vector3(-1.0, 0.4, z0 + 1.6), wood)                    # masa
			_box(root, Vector3(0.4, 0.4, 0.4), Vector3(-1.0, 1.0, z0 + 1.6), _mat(Color(0.12, 0.3, 0.12)), false) # bonsai
			_box(root, Vector3(1.4, 0.9, 0.04), Vector3(2.0, 1.7, z0 + 0.05), wood, false)             # cerceve
		"k2":
			for i in range(5):
				_box(root, Vector3(0.9, 0.5, 1.9), Vector3(-hx + 1.0 + i * 1.9, 0.25, z1 - 1.6 if false else z0 + 1.2), _mat(Color(0.8, 0.86, 0.9)))
				_box(root, Vector3(0.5, 0.35, 0.05), Vector3(-hx + 1.0 + i * 1.9, 1.4, z0 + 0.35), _mat(Color(0.1, 0.9, 0.5), 1.2), false)
		"mutfak":
			_box(root, Vector3(2.4, 0.9, 0.8), Vector3(0, 0.45, z0 + 0.8), _mat(Color(0.7, 0.72, 0.72)))
		"terapi":
			_box(root, Vector3(1.6, 0.4, 0.8), Vector3(-1.5, 0.2, z0 + 1.0), _mat(Color(0.4, 0.45, 0.5)))
			_box(root, Vector3(1.6, 1.6, 0.05), Vector3(2.0, 1.4, z0 + 0.05), _mat(Color(0.55, 0.7, 0.85), 0.8), false)  # balkon camı
		"nuray":
			_box(root, Vector3(1.8, 0.8, 0.8), Vector3(-1.2, 0.4, z0 + 0.8), wood)
			_box(root, Vector3(0.25, 0.4, 0.25), Vector3(2.5, 0.2, z0 + 0.6), _mat(Color(0.15, 0.4, 0.15)))  # kaktus
		"koridor":
			for z in [-6.0, -2.0, 2.0, 6.0]:
				_box(root, Vector3(0.9, 0.12, 0.3), Vector3(0, H - 0.1, z), _mat(Color(1, 1, 0.95), 1.0), false)
		"giris":
			_box(root, Vector3(4.0, 1.0, 0.8), Vector3(0, 0.5, z0 + 1.0), _mat(Color(0.6, 0.62, 0.64)))  # resepsiyon
			_box(root, Vector3(1.6, 1.4, 3.0), Vector3(3.5, 0.7, z0 + 2.0), _mat(Color(0.9, 0.9, 0.9)))   # ambulans (ilkel)
		"mezarlik":
			var stone := _mat(Color(0.5, 0.5, 0.48))
			for i in range(8):
				var x := -4.5 + i * 1.3
				if absf(x + 1.5) < 0.4 or absf(x - 1.5) < 0.4:
					continue
				_box(root, Vector3(0.4, 0.5, 0.12), Vector3(x, 0.25, -4.5), stone, false)
				_text(root, "K-%d" % (10 + i), Vector3(x, 0.7, -4.5), 0.004, Color(0.8, 0.8, 0.75, 0.8))
			_box(root, Vector3(0.5, 0.9, 0.5), Vector3(-hx + 0.6, 0.45, z1 - 1.0), _mat(Color(0.35, 0.4, 0.45)))  # ceşme
		"kose":
			_box(root, Vector3(2.0, 0.45, 0.7), Vector3(-1.5, 0.22, z0 + 1.0), _mat(Color(0.35, 0.3, 0.28)))  # bank
		"arsiv":
			for i in range(5):
				_box(root, Vector3(0.5, 2.2, 1.6), Vector3(-hx + 0.4, 1.1, -2.0 - i * 2.0), _mat(Color(0.28, 0.26, 0.22)), false)


# ---------------------------------------------------------------- etkilesim noktalari
func load_stage(spots: Array) -> void:
	for sn in spot_nodes:
		sn["body"].queue_free()
	spot_nodes = []
	for pn in phone_nodes:
		pn.queue_free()
	phone_nodes = []
	spots_data = spots
	for i in range(spots.size()):
		var sp: Dictionary = spots[i]
		var loc: String = sp["loc"]
		var p: Array = sp["p"]
		var col := Color(0.95, 0.8, 0.35)
		if sp.has("col"):
			var c: Array = sp["col"]
			col = Color(float(c[0]), float(c[1]), float(c[2]))
		var body := StaticBody3D.new()
		body.collision_layer = 2
		body.collision_mask = 0
		body.position = origin_of(loc) + Vector3(float(p[0]), float(p[1]), float(p[2]))
		body.rotation_degrees.y = float(sp.get("ry", 0.0))
		body.set_meta("id", "d%d" % i)
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = Vector3(0.7, 0.7, 0.4)
		cs.shape = bs
		body.add_child(cs)
		var mesh := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.38, 0.38, 0.12)
		mesh.mesh = bm
		mesh.material_override = _mat(col, 0.9)
		body.add_child(mesh)
		var lab := _text(body, String(sp["t"]), Vector3(0, 0.55, 0), 0.0045, Color(1, 0.97, 0.85))
		add_child(body)
		spot_nodes.append({"body": body, "mesh": mesh, "label": lab, "col": col})


func set_visible_spot(i: int, v: bool) -> void:
	var sn: Dictionary = spot_nodes[i]
	var b: StaticBody3D = sn["body"]
	b.visible = v
	b.collision_layer = 2 if v else 0


func set_done(i: int, done: bool) -> void:
	var sn: Dictionary = spot_nodes[i]
	var m: StandardMaterial3D = (sn["mesh"] as MeshInstance3D).material_override
	var c: Color = Color(0.4, 0.9, 0.5) if done else sn["col"]
	m.albedo_color = c
	m.emission = c


func show_phone(locs: Array, v: bool) -> void:
	for pn in phone_nodes:
		pn.queue_free()
	phone_nodes = []
	if not v:
		return
	for loc in locs:
		var d: Dictionary = LOCS[loc]
		var pp: Vector3 = d.get("ph", Vector3(0.0, 1.25, float(d["z0"]) + 0.6))
		var body := StaticBody3D.new()
		body.collision_layer = 2
		body.collision_mask = 0
		body.position = origin_of(loc) + pp
		body.set_meta("id", "phone")
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = Vector3(0.6, 0.6, 0.4)
		cs.shape = bs
		body.add_child(cs)
		var mesh := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.22, 0.3, 0.1)
		mesh.mesh = bm
		mesh.material_override = _mat(Color(0.2, 0.9, 0.7), 1.2)
		body.add_child(mesh)
		_text(body, "TELEFON (Hat)", Vector3(0, 0.45, 0), 0.0045, Color(0.6, 1.0, 0.85))
		add_child(body)
		phone_nodes.append(body)
