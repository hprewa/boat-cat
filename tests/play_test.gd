extends "../.ludwright/contract/wright_test.gd"
# Checks: Play starts
# The title gives way to play by itself, with no distance sailed, no fish and all 3 lives.


func plan() -> void:
	checkpoint("START", valid_state, 60)
	checkpoint("READY", playing, 300)


func playing() -> bool:
	return state.screen == "play" and state.session_active and state.input_enabled \
		and state.progress.distance == 0 and state.progress.fish == 0 and state.progress.lives == 3
