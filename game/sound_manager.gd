extends Node

@onready var button_sound : AudioStreamPlayer = $ButtonSFX

func play_button_sound() -> void:
	if button_sound:
		button_sound.play()
