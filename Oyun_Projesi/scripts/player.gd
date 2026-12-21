extends CharacterBody3D
## Birinci sahis oyuncu: WASD + fare. Etkilesim isini isinla (RayCast3D) yapar.

const SPEED := 3.4
signal stepped
var step_acc: float = 0.0

var yaw: float = 0.0
var pitch: float = 0.0
var active: bool = false
var head: Node3D
var cam: Camera3D
var ray: RayCast3D


func _ready() -> void:
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.3
	cap.height = 1.7
	cs.shape = cap
	cs.position = Vector3(0, 0.85, 0)
	add_child(cs)
	head = Node3D.new()
	head.position = Vector3(0, 1.6, 0)
	add_child(head)
	cam = Camera3D.new()
	cam.fov = 75.0
	head.add_child(cam)
	cam.make_current()
	ray = RayCast3D.new()
	ray.target_position = Vector3(0, 0, -2.8)
	ray.collision_mask = 3
	ray.collide_with_areas = false
	ray.collide_with_bodies = true
	ray.add_exception(self)
	cam.add_child(ray)


func apply_look() -> void:
	rotation.y = yaw
	head.rotation.x = pitch


func _unhandled_input(event: InputEvent) -> void:
	if not active:
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		yaw -= event.relative.x * 0.0025
		pitch = clampf(pitch - event.relative.y * 0.0025, -1.4, 1.4)
		apply_look()


func _physics_process(_delta: float) -> void:
	if not active or Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		velocity = Vector3.ZERO
		return
	var dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var d: Vector3 = global_transform.basis * Vector3(dir.x, 0.0, dir.y)
	d.y = 0.0
	d = d.normalized()
	velocity = Vector3(d.x * SPEED, -2.0, d.z * SPEED)
	move_and_slide()
	if d.length() > 0.1:
		step_acc += _delta
		if step_acc > 0.52:
			step_acc = 0.0
			stepped.emit()
	else:
		step_acc = 0.3


func get_target_id() -> String:
	ray.force_raycast_update()
	if ray.is_colliding():
		var c = ray.get_collider()
		if c != null and c.has_meta("id"):
			return String(c.get_meta("id"))
	return ""
