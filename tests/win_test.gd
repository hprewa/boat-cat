extends "boat.gd"
# Checks: Reaching the dock wins
# The boat dodges every rock until it reaches the dock; then the game says it's won, and ends.
# The runner gives a test a minute, so the river has 3000 frames (50 seconds) to be sailed.


func plan() -> void:
	checkpoint("START", valid_state, 60)
	checkpoint("READY", func(): return state.session_active and state.input_enabled, 300)
	checkpoint("COMPLETION", won, 3000)


func won() -> bool:
	dodge_rock()
	return state.progress.distance == state.progress.river_length and state.screen == "won" \
		and not state.session_active
