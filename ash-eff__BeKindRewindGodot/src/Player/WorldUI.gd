extends Control

onready var item_indicator = $Interact

func _on_GunCollider_gun_in_range() -> void:
	item_indicator.visible = true


func _on_GunCollider_gun_out_of_range() -> void:
	item_indicator.visible = false
