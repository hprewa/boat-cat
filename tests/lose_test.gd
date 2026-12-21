extends "boat.gd"
# Checks: Losing every life loses
# The boat steers into every rock until the third hit; then the game says it's lost, and ends.


func plan() -> void:
	checkpoint("START", valid_state, 60)
	checkpoint("READY", func(): return state.session_active and state.input_enabled, 300)
	checkpoint("COMPLETION", lost, 2400)


func lost() -> bool:
	move_boat_to(state.progress.next_rock_x)
	return state.progress.lives == 0 and state.screen == "lost" and not state.session_active
