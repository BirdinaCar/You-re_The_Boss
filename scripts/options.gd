extends Node2D

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_mute_pressed() -> void:
	Global.muted = 1 - Global.muted
	AudioServer.set_bus_mute(0, bool(Global.muted))
