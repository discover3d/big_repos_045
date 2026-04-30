extends Node2D

onready var active_gun = $ActiveGun
onready var inactive_gun = $InactiveGun
onready var active_gun_sprite = $ActiveGun/Sprite
onready var inactive_gun_sprite = $InactiveGun/Sprite

var gun
var sprite_x_base_offset

export (Resource) var primary_gun_resource
export (Resource) var secondary_gun_resource

signal add_ammo
signal equip_primary
signal equip_secondary

func _ready() -> void:
	sprite_x_base_offset = active_gun_sprite.position.x
	if primary_gun_resource:
		equip_gun(primary_gun_resource)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("swap") and not active_gun.is_reloading:
		swap_guns()

func _on_gun_picked_up(_gun_resource):
	var owned_gun = get_gun_already_owned(_gun_resource)
	if owned_gun:
		add_ammo(owned_gun, owned_gun.default_ammo_amount)
		return

	equip_gun(_gun_resource)

func get_gun_already_owned(resource):
	if primary_gun_resource == resource:
		return primary_gun_resource
	elif secondary_gun_resource == resource:
		return secondary_gun_resource
	return null	
	
func add_ammo(resource, amount):
	resource.current_ammo += amount
	
func equip_gun(_gun_resource):
	if primary_gun_resource:
		secondary_gun_resource = primary_gun_resource
		set_weapon_sprite(inactive_gun_sprite, secondary_gun_resource)
		emit_signal("equip_secondary", secondary_gun_resource)
	
	primary_gun_resource = _gun_resource	
	set_weapon_sprite(active_gun_sprite, primary_gun_resource)
	set_primary_sprite_position()
	emit_signal("equip_primary", primary_gun_resource)

func set_weapon_sprite(texture, resource):
	texture.set_texture(resource.gun_sprite)

func set_primary_sprite_position():
	active_gun_sprite.position.x = sprite_x_base_offset + primary_gun_resource.sprite_x_offset

func swap_guns() -> void:
	if secondary_gun_resource:
		var temp_resource = secondary_gun_resource
		secondary_gun_resource = primary_gun_resource
		primary_gun_resource = temp_resource
		emit_signal("equip_primary", primary_gun_resource)
		emit_signal("equip_secondary", secondary_gun_resource)
		set_weapon_sprite(active_gun_sprite, primary_gun_resource)
		set_primary_sprite_position()
		set_weapon_sprite(inactive_gun_sprite, secondary_gun_resource)
