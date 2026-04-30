extends Node2D

signal expend_ammo
signal gun_reloading
signal gun_reloaded

export (Resource) var gun_resource

onready var muzzle = $Muzzle
var current_time = 0
var is_reloading = false

func _on_equip_primary(resource) : gun_resource = resource

func _ready() -> void:
	print(name)

func _process(delta: float) -> void:
	rotate_gun()
	change_gun_z_axis()
	if Input.is_action_pressed("shoot"):
		pull_trigger(delta)
	if Input.is_action_just_pressed("reload"):
		reload_gun()

	
func rotate_gun():
	var mouse_position = get_global_mouse_position()
	look_at(mouse_position)
	
func change_gun_z_axis():
	var gun_degrees = global_rotation_degrees
	if gun_degrees <= -40.0 && gun_degrees >= -140.0:
		z_index = -1
	else:
		z_index = 0
		
func pull_trigger(delta):
	if not gun_resource or gun_resource.ammo_in_magazine <= 0: return
	var update_delta = 1.0 / gun_resource.shots_per_second
	current_time += delta
	if (current_time < update_delta):
		return

	current_time = 0
	fire_weapon()

func fire_weapon():
	match gun_resource.shot_type:
		0:
			var b = gun_resource.Bullet.instance()
			get_owner().get_owner().add_child(b)
			b.transform = muzzle.global_transform
		1:
			var b = gun_resource.Bullet.instance()
			get_owner().get_owner().add_child(b)
			b.transform = muzzle.global_transform
	expend_ammo(1)

func expend_ammo(amount):
	gun_resource.ammo_in_magazine -= 1
	emit_signal("expend_ammo")

func reload_gun():
	if not gun_resource or gun_resource.current_ammo == 0: return
	is_reloading = true
	emit_signal("gun_reloading")
	var current_ammo_in_gun = gun_resource.ammo_in_magazine
	var ammo_to_subtract = gun_resource.magazine_size - current_ammo_in_gun
	print("Start Reload")
	yield(get_tree().create_timer(gun_resource.reload_time), "timeout")
	gun_resource.current_ammo -= ammo_to_subtract
	if gun_resource.current_ammo < 0:
		gun_resource.current_ammo = 0
	gun_resource.ammo_in_magazine = gun_resource.magazine_size
	is_reloading = false
	emit_signal("gun_reloaded")
	print("End Reload")
