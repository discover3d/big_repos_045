extends Area2D
class_name Gun

export (Resource) var gun
onready var sprite = $Sprite

func _ready() -> void:
	reset_gun()
	set_sprite()
	
func reset_gun():
	gun.current_ammo = gun.default_ammo_amount
	gun.ammo_in_magazine = gun.magazine_size

func set_sprite():
	sprite.texture = gun.gun_sprite
