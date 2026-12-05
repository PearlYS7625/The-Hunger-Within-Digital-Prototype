extends CharacterBody2D
@export var stone_color: Color = Color.WHITE

const TILE_SIZE := 64
var moving := false

func _ready() -> void:
	add_to_group("stones")
	$Sprite2D.modulate = stone_color

func push(direction: Vector2) -> void:
	if moving:
		return
	# snap to one of the four directions
	if abs(direction.x) > abs(direction.y):
		direction = Vector2(sign(direction.x), 0)
	else:
		direction = Vector2(0, sign(direction.y))
	var motion := direction * TILE_SIZE
	# don't move if something (a wall, another stone) is in the way
	if test_move(global_transform, motion):
		return
	moving = true
	var tween := create_tween()
	tween.tween_property(self, "global_position", global_position + motion, 0.15)
	tween.finished.connect(func(): moving = false)
