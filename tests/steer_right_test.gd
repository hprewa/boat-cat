extends "../.ludwright/contract/wright_test.gd"
# Checks: Holding `move_right` steers the boat right
# Holding the key, the boat moves right of where it was, then stops at the river's edge, 1200.

var start_x := 0.0  # where the boat was when the key went down
var last_x := -1.0
var still := 0  # frames the boat has stayed where it is


func plan() -> void:
	checkpoint("START", valid_state, 60)
	checkpoint("READY", func(): return state.session_active and state.input_enabled, 300)
	checkpoint("PROGRESS", func(): return state.progress.boat_x > start_x, 60, hold_key)
	checkpoint("PROGRESS", func(): return stopped() and state.progress.boat_x == 1200, 600)


func hold_key() -> void:
	start_x = state.progress.boat_x
	press("move_right")


# True once the boat has stayed where it is for 10 frames.
func stopped() -> bool:
	still = still + 1 if state.progress.boat_x == last_x else 0
	last_x = state.progress.boat_x
	return still >= 10
