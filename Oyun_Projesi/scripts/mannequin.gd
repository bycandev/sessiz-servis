extends Node3D
## GECICI MANKEN (placeholder). GERCEK KARAKTER MODELI DEGILDIR.
## Dis kamera, portre ve animasyon sistemini calistirmak icin kullanilir; gercek rigli model gelince
## yalnizca bu sahne dugumu yerine konur (bkz. docs/DURUM.md).

var role: int = 0
var t: float = 0.0
var walking: bool = false
var phone_pose: bool = false
var seated: bool = false
var torso: MeshInstance3D
var arm_r: Node3D
var arm_l: Node3D
var elbow_r: Node3D
var leg_r: Node3D
var leg_l: Node3D
var head: Node3D


func _mat(c: Color, rough: float = 0.85) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.roughness = rough
	return m


func _cap(parent: Node, pos: Vector3, radius: float, height: float, col: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var cm := CapsuleMesh.new()
	cm.radius = radius
	cm.height = height
	mi.mesh = cm
	mi.material_override = _mat(col)
	mi.position = pos
	parent.add_child(mi)
	return mi


func _sph(parent: Node, pos: Vector3, radius: float, col: Color, sy: float = 1.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = radius
	sm.height = radius * 2.0
	mi.mesh = sm
	mi.material_override = _mat(col)
	mi.position = pos
	mi.scale = Vector3(1, sy, 1)
	parent.add_child(mi)
	return mi


func setup(r: int) -> void:
	role = r
	var skin := Color(0.83, 0.69, 0.6) if r == 0 else Color(0.72, 0.56, 0.45)
	var cloth := Color(0.62, 0.69, 0.76) if r == 0 else Color(0.13, 0.14, 0.18)
	var pants := Color(0.55, 0.62, 0.7) if r == 0 else Color(0.09, 0.09, 0.11)
	var hair := Color(0.09, 0.06, 0.05) if r == 0 else Color(0.17, 0.12, 0.09)
	if r == 2:   # Gorevli (Final): acik mavi forma
		cloth = Color(0.35, 0.5, 0.62)
		pants = Color(0.2, 0.28, 0.36)
	elif r == 3:   # Hemsire (Final): beyaz onluk
		cloth = Color(0.92, 0.93, 0.93)
		pants = Color(0.88, 0.9, 0.9)
		hair = Color(0.3, 0.2, 0.12)
	torso = _cap(self, Vector3(0, 1.25, 0), 0.17, 0.62, cloth)
	torso.scale = Vector3(1.0, 1.0, 0.72)
	_cap(self, Vector3(0, 1.0, 0), 0.165, 0.34, pants)
	head = Node3D.new()
	head.position = Vector3(0, 1.68, 0)
	add_child(head)
	_sph(head, Vector3.ZERO, 0.105, skin, 1.12)
	if r == 0 or r == 3:
		_sph(head, Vector3(0, 0.03, 0.025), 0.112, hair, 1.1)
		_cap(head, Vector3(0, -0.2, 0.07), 0.095, 0.48, hair)
	else:
		_sph(head, Vector3(0, 0.045, 0.02), 0.108, hair, 0.85)
	var neck := _cap(self, Vector3(0, 1.57, 0), 0.045, 0.14, skin)
	neck.rotation_degrees.x = 0
	for side in [-1, 1]:
		var sh := Node3D.new()
		sh.position = Vector3(0.23 * side, 1.5, 0)
		add_child(sh)
		_cap(sh, Vector3(0, -0.16, 0), 0.052, 0.34, cloth)
		var el := Node3D.new()
		el.position = Vector3(0, -0.32, 0)
		sh.add_child(el)
		_cap(el, Vector3(0, -0.15, 0), 0.045, 0.32, cloth if r == 1 else skin)
		_sph(el, Vector3(0, -0.32, 0), 0.04, skin)
		if side == 1:
			arm_r = sh
			elbow_r = el
		else:
			arm_l = sh
			if r == 0:
				var band := MeshInstance3D.new()
				var cm := CylinderMesh.new()
				cm.top_radius = 0.048
				cm.bottom_radius = 0.048
				cm.height = 0.04
				band.mesh = cm
				band.material_override = _mat(Color(0.95, 0.95, 0.92))
				band.position = Vector3(0, -0.27, 0)
				el.add_child(band)
		var hip := Node3D.new()
		hip.position = Vector3(0.09 * side, 0.92, 0)
		add_child(hip)
		_cap(hip, Vector3(0, -0.45, 0), 0.075, 0.92, pants)
		var foot := _cap(hip, Vector3(0, -0.9, -0.05), 0.06, 0.2, Color(0.08, 0.08, 0.08))
		foot.rotation_degrees.x = 90
		if side == 1:
			leg_r = hip
		else:
			leg_l = hip


func _process(delta: float) -> void:
	if not visible:
		return
	t += delta
	var sw := sin(t * 6.0) * 0.55 if walking else 0.0
	leg_r.rotation.x = sw
	leg_l.rotation.x = -sw
	if seated:
		leg_r.rotation.x = 1.5
		leg_l.rotation.x = 1.5
	arm_l.rotation.x = sw * 0.8
	if phone_pose:
		arm_r.rotation.x = 0.95
		elbow_r.rotation.x = 2.1
	else:
		arm_r.rotation.x = -sw * 0.8
		elbow_r.rotation.x = 0.15 if not walking else 0.35
	torso.scale.y = 1.0 + sin(t * 1.7) * 0.008
	head.rotation.y = sin(t * 0.5) * 0.08
