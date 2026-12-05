extends Area2D

signal solved_changed(statue, is_solved)

@export var required_color: Color = Color.WHITE
var is_solved := false

func _ready() -> void:
	$Plate.modulate = required_color.darkened(0.5)
	body_entered.connect(_check)
	body_exited.connect(_check)

func _check(_body: Node) -> void:
	var now_solved := false
	for body in get_overlapping_bodies():
		if body.is_in_group("stones") and body.stone_color == required_color:
			now_solved = true
	if now_solved != is_solved:
		is_solved = now_solved
		$Plate.modulate = required_color if is_solved else required_color.darkened(0.5)
		solved_changed.emit(self, is_solved)
