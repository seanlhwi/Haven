extends Control

const FIRST_LEVEL = "res://game.tscn"

@onready var play_button: Button = $VBoxContainer/Play
@onready var credits_button: Button = $VBoxContainer/Credits

func _ready() -> void:
	play_button.pressed.connect(_on_play_pressed)
	credits_button.pressed.connect(_on_credits_pressed)
	play_button.grab_focus() # lets keyboard/controller select it right away

func _on_play_pressed() -> void:
	GameState.new_game()
	get_tree().change_scene_to_file(FIRST_LEVEL)

func _on_credits_pressed() -> void:
	get_tree().quit()
