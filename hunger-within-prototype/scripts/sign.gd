extends Area2D

@export_multiline var message := "Write your cryptic hint here."

var player_near := false

func _ready() -> void:
	body_entered.connect(_on_enter)
	body_exited.connect(_on_exit)
	$TextBox.visible = false
	$TextBox/Panel/Label.text = message

func _is_player(body: Node) -> bool:
	return body is CharacterBody2D and not body.is_in_group("stones")

func _on_enter(body: Node) -> void:
	if _is_player(body):
		player_near = true

func _on_exit(body: Node) -> void:
	if _is_player(body):
		player_near = false
		$TextBox.visible = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		print("interact pressed, player_near = ", player_near)
	if player_near and event.is_action_pressed("interact"):
		$TextBox.visible = not $TextBox.visible
		
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		print("key pressed: ", event.as_text())
