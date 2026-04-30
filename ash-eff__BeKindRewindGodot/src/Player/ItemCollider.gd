extends Area2D

signal gun_in_range
signal gun_out_of_range
signal pickup_gun

var touching_gun
export (Resource) var current_gun_resource

func _process(delta: float) -> void:
	if touching_gun && Input.is_action_pressed("interact"):
		pick_up_gun()

func _on_ItemCollider_area_entered(area: Area2D) -> void:
	if area.is_in_group("Gun"):
		touching_gun = area
		print(touching_gun)
		emit_signal("gun_in_range")


func _on_ItemCollider_area_exited(area: Area2D) -> void:
	if area.is_in_group("Gun"):
		touching_gun = null
		emit_signal("gun_out_of_range")
 
func pick_up_gun():
	current_gun_resource = touching_gun.gun
	touching_gun.queue_free()
	emit_signal("pickup_gun", current_gun_resource)
	current_gun_resource = null
