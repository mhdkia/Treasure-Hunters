extends Node
var score := 0
var keys := 0

signal score_changed
signal keys_changed
var has_key = false


func add_score(amount):
	score += amount
	emit_signal("score_changed", score)
	
func add_keys():
	keys += 1
	has_key = true
	
	emit_signal("keys_changed", has_key)

func use_key():
	has_key = false
	emit_signal("key_changed", has_key)
func reset_game():
	score = 0
	has_key = false
	emit_signal("score_changed", score)
	emit_signal("key_changed", has_key)
