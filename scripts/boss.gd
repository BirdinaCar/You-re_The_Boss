extends Node2D

@onready var hands: AnimatedSprite2D = $Hands
@onready var eye: AnimatedSprite2D = $Eye
@onready var health_bar: ProgressBar = $HealthBar
@onready var label: Label = $Label
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var laser_1: AudioStreamPlayer = $Laser1
@onready var smash_1: AudioStreamPlayer = $Smash1
@onready var heal: AudioStreamPlayer = $Heal
@onready var title: Label = $name

signal screen_shake_smash
signal beam_shake
signal eye_shake

var energy = 10
var your_turn = true
var health = 100
var player_health = 100
var ran = 1
var skipped = false
var max_health = 100

signal set_energy(energy)
signal player_turn(your_turn, health, player_health, max_health)
signal skip(skipped)

func _ready() -> void:
	title.text = (str(Global.title) + (", THE DESTROYER"))

	animation_player.play("reg")

	if Global.num_of_goes == 0:
		player_health = 100
	elif Global.num_of_goes == 1:
		player_health = 110
	elif Global.num_of_goes == 2:
		player_health = 120
	elif Global.num_of_goes == 3:
		player_health = 130
	elif Global.num_of_goes == 4:
		player_health = 150
	elif Global.num_of_goes == 5:
		player_health = 200
	elif Global.num_of_goes == 6:
		player_health = 250
	elif Global.num_of_goes == 7:
		player_health = 300
	elif Global.num_of_goes == 8:
		player_health = 400
	elif Global.num_of_goes == 9:
		player_health = 500
	elif Global.num_of_goes == 10:
		player_health = 600

	max_health = player_health


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("handbeams") and energy >= 1 and your_turn:
		hands.play("hand-beams")
		laser_1.play()
		energy -= 1
		player_health -= 10
		your_turn = false

		beam_shake.emit()

		await hands.animation_finished

		hands.play("regular")

	if Input.is_action_just_pressed("handsmash") and energy >= 1 and your_turn:
		hands.play("hand-smash")
		smash_1.play()
		energy -= 1
		player_health -= 10
		your_turn = false

		screen_shake_smash.emit()

		await hands.animation_finished

		hands.play("regular")

	if Input.is_action_just_pressed("eyebeam") and energy >= 2 and your_turn:
		eye.play("eye_beam")
		hands.play("eye-beam")
		laser_1.play()
		energy -= 2
		player_health -= 20
		your_turn = false

		eye.position = Vector2(0, -444)

		eye_shake.emit()

		await eye.animation_finished

		eye.play("Regular")
		hands.play("regular")

		eye.position = Vector2(0, 0)

	if Input.is_action_just_pressed("heal") and energy >= 1 and your_turn:
		eye.play("heal")
		heal.play()

		energy -= 1
		your_turn = false

		await eye.animation_finished

		if health <= 89:
			health += 10
		else:
			health = 100

		eye.play("Regular")

	if Input.is_action_just_pressed("reset"):
		energy += 1
		your_turn = true

	if Input.is_action_just_pressed("skip") and your_turn:
		your_turn = false

		if ran == 1:
			skipped = true
			skip.emit(skipped)
			animation_player.play("blocked")
		else:
			animation_player.play("reg")

	if Input.is_action_just_pressed("bothbeams") and energy >= 4 and your_turn:
		eye.play("eye_beam")
		hands.play("hand-beams")
		laser_1.play()
		energy -= 4
		player_health -= 30
		your_turn = false

		eye.position = Vector2(0, -444)

		eye_shake.emit()
		screen_shake_smash.emit()

		await eye.animation_finished

		eye.play("Regular")
		hands.play("regular")

		eye.position = Vector2(0, 0)

	if Input.is_action_pressed("dmg"):
		health -= 1

	player_turn.emit(your_turn, health, player_health, max_health)
	set_energy.emit(energy)

	health_bar.value = health

	ran = randi_range(1, 2)

	if health <= 0:
		get_tree().change_scene_to_file("res://scenes/lose.tscn")

func _on_hero_boss_turn(boss_hp: Variant, hero_hp: Variant) -> void:
	your_turn = true

	energy += 1
	print(energy)

	health = boss_hp
	player_health = hero_hp
	skipped = false
