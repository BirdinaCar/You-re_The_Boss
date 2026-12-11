extends Node2D

@onready var start: Button = $Start
@onready var textinput: Node2D = $textinput

var name_pressed = 0

func _ready() -> void:
	Global.in_game = false

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/arena.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_change_name_pressed() -> void:
	name_pressed = 1 - name_pressed

func _process(_delta: float) -> void:
	if name_pressed == 1:
		textinput.visible = true
	else:
		textinput.visible = false

func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://options.tscn")

func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
