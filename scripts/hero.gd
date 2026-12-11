extends AnimatedSprite2D

@onready var p_hp: Label = $"player hp"

var pos = Vector2(position.x, position.y)
var target_pos
var target_x = 0
var target_y = 0
var boss_hp = 100
var hero_hp = 100
var max_hp = 100
var speed: float = 1
var going = false
var attack_anim = false
var skip = false
var is_dead = false

signal boss_turn(boss_hp, hero_hp)

func _ready() -> void:
	target_x = randf_range(140, 1100)
	target_y = randf_range(140, 500)

	target_pos = Vector2(target_x, target_y)

func set_target_pos_ran():
#after hero attacks, sets it's target position to random on the board
	target_x = randf_range(140, 1100)
	target_y = randf_range(140, 500)

	target_pos = Vector2(target_x, target_y)

func go_to_boss():
	target_x = 550
	target_y = 620

	target_pos = Vector2(target_x, target_y)

func _process(delta: float) -> void:
	if is_dead:
		return

	if hero_hp > 0:
		position = position.lerp(target_pos, speed * delta)

	if hero_hp <= 0:
		is_dead = true
		play("death")
		await animation_finished
		Global.num_of_goes += 1
		get_tree().change_scene_to_file("res://scenes/win.tscn")

	elif position.distance_to(target_pos) > 25:
		play("walk")

	elif attack_anim:
		play("attack")
		await animation_finished
		attack_anim = false

	else:
		play("default")

	p_hp.text = (str(hero_hp) + "/" + str(max_hp))

func _on_boss_player_turn(your_turn: Variant, health: Variant, player_health: Variant, max_health: Variant) -> void:
	boss_hp = health
	hero_hp = player_health
	max_hp = max_health

	if !your_turn:
		go_to_boss()
		

	if position.distance_to(Vector2(550, 620)) <= 25:
		going = false
		if !skip:
			attack_anim = true
			boss_hp -= randf_range(7, 20)
			await animation_finished
		skip = false

		if !going:

			set_target_pos_ran()
			going = true
			boss_turn.emit(boss_hp, hero_hp)

func _on_boss_skip(skipped: Variant) -> void:
	skip = skipped
