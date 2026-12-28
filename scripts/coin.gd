extends Area2D
## A collectible coin. Emits `collected` when the player touches it,
## then removes itself. The main scene counts the signals.

signal collected

var _base_y := 0.0
var _time := 0.0


func _ready() -> void:
	_base_y = position.y
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	# Gentle bobbing so the coin feels alive.
	_time += delta
	position.y = _base_y + sin(_time * 3.0) * 4.0


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		collected.emit()
		queue_free()
