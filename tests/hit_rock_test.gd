extends "boat.gd"
# Checks: A rock that reaches the boat costs a life
# The boat steers into where the next rock will reach it, until a rock costs one life.

var before := {}  # the counts when this try began


func plan() -> void:
	checkpoint("START", valid_state, 60)
	checkpoint("READY", func(): return state.session_active and state.input_enabled, 300)
	checkpoint("PROGRESS", hitting, 1200)


func hitting() -> bool:
	if before.is_empty():
		before = state.progress.duplicate()
	move_boat_to(state.progress.next_rock_x)
	return state.progress.lives == before.lives - 1
