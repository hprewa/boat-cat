extends "boat.gd"
# Checks: The river gets harder
# The boat dodges every rock, and once it has sailed past 200 metres, the river flows faster than
# the 10 metres a second it starts at.


func plan() -> void:
	checkpoint("START", valid_state, 60)
	checkpoint("READY", func(): return state.session_active and state.input_enabled and state.progress.speed == 10, 300)
	checkpoint("PROGRESS", faster, 1800)


func faster() -> bool:
	dodge_rock()
	return state.progress.distance > 200 and state.progress.speed > 10
