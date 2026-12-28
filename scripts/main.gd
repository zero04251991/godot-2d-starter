extends Node2D
## Main scene logic: counts the coins in the level, updates the HUD,
## shows a win message when all coins are collected, and restarts
## the level when the `restart` action (R) is pressed.

var _coins_left := 0

@onready var _coins_label: Label = $HUD/CoinsLabel
@onready var _win_label: Label = $HUD/WinLabel


func _ready() -> void:
	var coins := get_tree().get_nodes_in_group("coins")
	_coins_left = coins.size()
	for coin in coins:
		coin.collected.connect(_on_coin_collected)
	_update_label()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()


func _on_coin_collected() -> void:
	_coins_left -= 1
	_update_label()
	if _coins_left <= 0:
		_win_label.visible = true


func _update_label() -> void:
	_coins_label.text = "Coins left: %d" % _coins_left
