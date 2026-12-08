extends Node
class_name Main

@onready var stage_scene : PackedScene = preload("res://game/stage/stage.tscn")
@onready var main_menu_scene : PackedScene = preload("res://game/menus/main_menu.tscn")
@onready var intro_scene : PackedScene = preload("res://game/cutscenes/intro.tscn")
@onready var stage2_scene : PackedScene = preload("res://game/stage/Stage_2.tscn")
@onready var stage3_scene : PackedScene = preload("res://game/stage/Stage_3.tscn")
@onready var ending1 : PackedScene = preload("res://game/cutscenes/ending.tscn")

var main: Node
var stage: Stage

@export var unlocked_entries: Array[PackedScene] = []
@export var button_sound:AudioStreamMP3


func _ready() -> void:
	MainSingleton.main = self


func change_scene(new_scene: PackedScene) -> void:
	if MainSingleton.main.get_children().size() > 0:
		MainSingleton.main.get_child(0).queue_free()
		var new_scene_instance = new_scene.instantiate()
		MainSingleton.main.add_child(new_scene_instance)
	return
	# Add button sounds
	var buttons: Array = get_tree().get_nodes_in_group("Button")
	for inst in buttons:
		inst.connect("pressed", self, "on_button_pressed")

func on_button_pressed()->void:
	button_sound.play()

func go_to_main_menu() -> void:
	change_scene(main_menu_scene)

func go_to_stage() -> void:
	change_scene(stage2_scene)

func go_to_stage_3() -> void:
	change_scene(stage3_scene)

func go_to_menu() -> void:
	change_scene(main_menu_scene)

func go_to_intro() -> void:
	change_scene(intro_scene)

func go_to_ending() -> void:
	change_scene(ending1)
