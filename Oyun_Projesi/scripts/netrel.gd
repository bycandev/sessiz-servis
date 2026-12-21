extends Node
## Lobi + aktarma (relay) katmani. Dugum yolu hem sunucuda hem istemcide /root/Main/Net olmalidir (RPC eslesmesi).
## Sunucu (headless): oda listesi tutar, iki oyuncuyu eslestirir, oyun olaylarini iki oyuncu arasinda iletir.
## Oyun mantigi sunucuda CALISMAZ; yalnizca mesaj iletilir (oyuncular birbirini dogrudan gormez, IP paylasilmaz).

var main: Node
var is_server: bool = false
var rooms: Dictionary = {}       # id -> {name, role (kurucunun karakteri), host, guest}
var peer_room: Dictionary = {}   # peer_id -> oda id
var next_id: int = 1
var peer_ver: Dictionary = {}    # peer_id -> istemci surumu (c_hello gelmediyse "0")


func setup_server() -> void:
	is_server = true
	multiplayer.peer_disconnected.connect(func(id: int):
		_leave(id)
		peer_ver.erase(id))


func _other(r: Dictionary, me: int) -> int:
	return int(r["guest"]) if int(r["host"]) == me else int(r["host"])


func _list() -> Array:
	var out: Array = []
	for id in rooms:
		var r: Dictionary = rooms[id]
		if int(r["guest"]) == 0:
			out.append({"id": id, "name": r["name"], "role": r["role"]})
	return out


func _broadcast_list() -> void:
	for p in multiplayer.get_peers():
		if not peer_room.has(p):
			s_rooms.rpc_id(p, _list())


func _leave(me: int) -> void:
	if not peer_room.has(me):
		return
	var id: int = peer_room[me]
	peer_room.erase(me)
	if rooms.has(id):
		var r: Dictionary = rooms[id]
		var other := _other(r, me)
		if other != 0 and other != me and peer_room.has(other):
			peer_room.erase(other)
			s_partner_left.rpc_id(other)
		rooms.erase(id)
	_broadcast_list()


# ---------------------------------------------------------------- istemci -> sunucu
@rpc("any_peer", "call_remote", "reliable")
func c_list() -> void:
	if is_server:
		s_rooms.rpc_id(multiplayer.get_remote_sender_id(), _list())


@rpc("any_peer", "call_remote", "reliable")
func c_hello(ver: String) -> void:
	if is_server:
		var me := multiplayer.get_remote_sender_id()
		peer_ver[me] = ver.substr(0, 16)
		s_version.rpc_id(me, main.VERSION)


@rpc("any_peer", "call_remote", "reliable")
func c_create(room_name: String, role: int) -> void:
	if not is_server:
		return
	var me := multiplayer.get_remote_sender_id()
	if peer_room.has(me):
		return
	var id := next_id
	next_id += 1
	rooms[id] = {"name": room_name.strip_edges().substr(0, 32), "role": clampi(role, 0, 1), "host": me, "guest": 0}
	peer_room[me] = id
	s_created.rpc_id(me, id)
	_broadcast_list()


@rpc("any_peer", "call_remote", "reliable")
func c_join(id: int) -> void:
	if not is_server:
		return
	var me := multiplayer.get_remote_sender_id()
	if peer_room.has(me):
		return
	if not rooms.has(id) or int(rooms[id]["guest"]) != 0:
		s_error.rpc_id(me, "Oda dolu ya da kapanmış.")
		s_rooms.rpc_id(me, _list())
		return
	var r: Dictionary = rooms[id]
	var hv: String = str(peer_ver.get(int(r["host"]), "0"))
	var mv: String = str(peer_ver.get(me, "0"))
	if hv != mv:
		s_error.rpc_id(me, "Sürümlerin farklı (sende v%s, odada v%s). Aynı sürümü kullanmanız gerekir; güncel: v%s." % [mv, hv, main.VERSION])
		return
	r["guest"] = me
	peer_room[me] = id
	s_paired.rpc_id(int(r["host"]), int(r["role"]), true)
	s_paired.rpc_id(me, 1 - int(r["role"]), false)
	_broadcast_list()


@rpc("any_peer", "call_remote", "reliable")
func c_leave() -> void:
	if is_server:
		_leave(multiplayer.get_remote_sender_id())
		s_rooms.rpc_id(multiplayer.get_remote_sender_id(), _list())


@rpc("any_peer", "call_remote", "reliable")
func c_relay(fn: String, args: Array) -> void:
	if not is_server:
		return
	var me := multiplayer.get_remote_sender_id()
	if not peer_room.has(me) or not rooms.has(peer_room[me]):
		return
	var other := _other(rooms[peer_room[me]], me)
	if other != 0:
		s_relay.rpc_id(other, fn, args)


# ---------------------------------------------------------------- sunucu -> istemci
@rpc("authority", "call_remote", "reliable")
func s_version(latest: String) -> void:
	main._on_server_version(latest)


@rpc("authority", "call_remote", "reliable")
func s_rooms(list: Array) -> void:
	main._lobby_update(list)


@rpc("authority", "call_remote", "reliable")
func s_created(_id: int) -> void:
	main._lobby_created()


@rpc("authority", "call_remote", "reliable")
func s_paired(role: int, creator: bool) -> void:
	main._on_paired(role, creator)


@rpc("authority", "call_remote", "reliable")
func s_partner_left() -> void:
	main._on_partner_left()


@rpc("authority", "call_remote", "reliable")
func s_error(msg: String) -> void:
	main._lobby_error(msg)


@rpc("authority", "call_remote", "reliable")
func s_relay(fn: String, args: Array) -> void:
	main._remote_do(fn, args)
