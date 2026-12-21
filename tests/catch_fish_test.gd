extends "boat.gd"
# Checks: A fish that reaches the boat is caught
# The boat steers to where the next fish will reach it, until one is caught with no life lost.

var before := {}  # the counts when this try began


func plan() -> void:
	checkpoint("START", valid_state, 60)
	checkpoint("READY", func(): return state.session_active and state.input_enabled, 300)
	checkpoint("PROGRESS", catching, 1200)


func catching() -> bool:
	if before.is_empty() or state.progress.lives != before.lives:
		before = state.progress.duplicate()  # a rock hit the boat on its way: try the next fish
	move_boat_to(state.progress.next_fish_x)
	return state.progress.fish == before.fish + 1 and state.progress.lives == before.lives
