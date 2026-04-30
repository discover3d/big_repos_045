extends Resource
class_name GunResource

signal gun_touched

export (String) var gun_name
export (Texture) var gun_sprite
export (PackedScene) var Bullet
enum ShotType {Blast, Single}
export (ShotType) var shot_type
export (int) var magazine_size
export (int) var default_ammo_amount
export (float) var reload_time
export (float) var shots_per_second
export (float) var sprite_x_offset

var current_ammo
var ammo_in_magazine
