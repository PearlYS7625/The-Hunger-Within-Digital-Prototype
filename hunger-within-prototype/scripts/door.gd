extends Area2D

signal player_exited

@export var statues: Array[Area2D] = []
@export var fade_time := 1.5

var active := false
var triggered := false
var player_near := false
var player_body: Node = null

func _ready() -> void:
	for s in statues:
		s.solved_changed.connect(_on_statue_changed)
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	_set_active(false)

func _on_statue_changed(_statue, _is_solved) -> void:
	for s in statues:
		if not s.is_solved:
			_set_active(false)
			return
	_set_active(true)

func _set_active(on: bool) -> void:
	active = on
	visible = on

func _is_player(body: Node) -> bool:
	return body is CharacterBody2D and not body.is_in_group("stones")

func _on_body_entered(body: Node) -> void:
	if _is_player(body):
		player_near = true
		player_body = body

func _on_body_exited(body: Node) -> void:
	if _is_player(body):
		player_near = false

func _unhandled_input(event: InputEvent) -> void:
	if active and player_near and not triggered and event.is_action_pressed("interact"):
		triggered = true
		get_viewport().set_input_as_handled()
		if player_body:
			player_body.set_physics_process(false)  # freeze the player
		_fade_to_black()

func _fade_to_black() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 100  # draws above everything
	add_child(layer)

	var rect := ColorRect.new()
	rect.color = Color.BLACK
	rect.modulate.a = 0.0
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(rect)
	rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var tween := create_tween()
	tween.tween_property(rect, "modulate:a", 1.0, fade_time)
	await tween.finished
	player_exited.emit()
	# Next step goes here, for example:
	# get_tree().change_scene_to_file("res://scenes/main.tscn")
