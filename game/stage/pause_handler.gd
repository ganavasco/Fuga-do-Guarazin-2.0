extends Node

@export var pause_menu : Control
@export var pause_timer : Timer

var can_pause : bool = true

func _ready() -> void:
	if pause_menu:
		pause_menu.hide()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		pause()
		#print("pause")

func pause() -> void:
	if not can_pause:
		return
	var is_paused = get_tree().paused
	get_tree().paused = not is_paused
	pause_timer.start(0)
	can_pause = false
	update_pause_menu(not is_paused)

func update_pause_menu(is_paused : bool):
	if not pause_menu:
		return
	if is_paused:
		pause_menu.show()
	else:
		pause_menu.hide()


func _on_continuar_button_up() -> void:
	pause()
	#var input = InputEventAction.new()
	#input.action = "pause"
	#input.pressed = true
	#Input.parse_input_event(input)

func _on_menu_principal_button_up() -> void:
	get_tree().paused = false
	MainSingleton.go_to_main_menu()


func _on_timer_timeout() -> void:
	can_pause = true
