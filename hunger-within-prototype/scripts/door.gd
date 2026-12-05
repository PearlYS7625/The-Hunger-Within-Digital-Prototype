extends Area2D

signal player_exited

@export var statues: Array[Area2D] = []
var active := false

func _ready() -> void:
	for s in statues:
		s.solved_changed.connect(_on_statue_changed)
	body_entered.connect(_on_body_entered)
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
	$CollisionShape2D.set_deferred("disabled", not on)

func _on_body_entered(body: Node) -> void:
	if active and body is CharacterBody2D and not body.is_in_group("stones"):
		player_exited.emit()
		print("Level complete")
