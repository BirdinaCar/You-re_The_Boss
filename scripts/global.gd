extends Node2D

@onready var ingame: AudioStreamPlayer = $ingame
@onready var menu: AudioStreamPlayer = $menu

var num_of_goes = 0
var title = "GARMOK"
var muted = 0
var in_game = false

func _process(_delta: float) -> void:
	if in_game:
		menu.stop()
		if !ingame.playing:
			ingame.play()
	else:
		ingame.stop()
		if !menu.playing:
			menu.play()
