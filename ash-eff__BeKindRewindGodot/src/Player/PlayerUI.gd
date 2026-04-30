extends CanvasLayer

onready var ammo_label = $PrimaryAmmo
onready var second_ammo_label = $SecondaryAmmo
onready var gun_texture = $PrimaryTexture

var current_gun
var second_gun
 
func _on_ActiveGun_expend_ammo() -> void:
	ammo_label.text = "%s / %s" %[current_gun.ammo_in_magazine, current_gun.current_ammo]
	
func _on_ActiveGun_gun_reloaded() -> void:
	ammo_label.text = "%s / %s" %[current_gun.ammo_in_magazine, current_gun.current_ammo]

func _on_GunHandler_equip_primary(_primary_resource) -> void:
	current_gun = _primary_resource
	ammo_label.text = "%s / %s" %[current_gun.ammo_in_magazine, current_gun.current_ammo]
	gun_texture.texture = current_gun.gun_sprite

func _on_GunHandler_equip_secondary(_secondary_resource) -> void:
	second_gun = _secondary_resource
	second_ammo_label.text = "%s / %s" %[second_gun.ammo_in_magazine, second_gun.current_ammo]
	#gun_texture.texture = second_gun.gun_sprite
