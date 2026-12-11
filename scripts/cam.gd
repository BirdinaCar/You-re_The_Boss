class_name ShakeableCamera extends Camera2D

@onready var shake_timer: Timer = $"shake timer"
@onready var shake_timer_2: Timer = $"shake timer 2"
@onready var shake_timer_3: Timer = $"shake timer 3"
@onready var energy_label: Label = $EnergyLabel

# most of this script belongs to https://forum.godotengine.org/t/additive-2d-camera-shake-for-overlapping-shakes-in-rapid-succession/108424

var shaking := false
var remaining_time : float = 0
var elapsed_time : float = 0

#strength controlls the overall magnitude of the shake
#while smoothness controlls how smooth motion is, kind of "anti-strength"
var smoothness :float = 0.5 #0-1, higher values smooth out the shake motion more so that it's less jarring
var current_strength :float = 0

func _ready() -> void:
	pass

func rand_offset_from_strength()-> Vector2:
	var vec = Vector2()
	vec.x = randf_range(-current_strength, current_strength)
	vec.y = randf_range(-current_strength, current_strength)
	return vec

func shake(time:float, strength: float):

	#If the camera is already shaking, then
		#reset the elapsed time and remaining time of the shake
		#boost the strength of the shake, so that shakes have an additive effect
	remaining_time = time
	current_strength += strength 
	elapsed_time = 0.0

	var offset_position := Vector2(0,0)
	var _offset_rotation = 0

	#If shakes overlap, any subsequent call only effects the shake by changing
	#the variables. The first call handles the actual shaking.
	if not shaking:
		shaking = true
		while elapsed_time < remaining_time:

			#gradually decay the strength
			current_strength = lerpf(current_strength, 0, elapsed_time/remaining_time)

			#smooth motion in the offset between random values
			offset_position = offset_position.lerp(rand_offset_from_strength(), 1-smoothness)

			#lerp back towards zero offset over time
			offset_position = offset_position.lerp(Vector2(0,0), elapsed_time/remaining_time)
			offset = offset_position

			#if you want to add rotation to the shake, uncomment the line below 
			#rotation = lerpf(randf_range(deg_to_rad(0),deg_to_rad(0)),0, elapsed_time/remaining_time)

			elapsed_time += get_process_delta_time()
			await get_tree().process_frame

		shaking = false

func _on_boss_screen_shake_smash() -> void:
	shake_timer.start()

func _on_shake_timer_timeout() -> void:
	shake(2, 50)
	shake_timer.stop()

func _on_boss_beam_shake() -> void:
	shake_timer_2.start()

func _on_shake_timer_2_timeout() -> void:
	shake(5, 50)
	shake_timer_2.stop()

func _on_boss_eye_shake() -> void:
	shake_timer_3.start()

func _on_shake_timer_3_timeout() -> void:
	shake(10, 100)
	shake_timer_3.stop()

func _on_boss_set_energy(energy: Variant) -> void:
	energy_label.text = str(energy)
