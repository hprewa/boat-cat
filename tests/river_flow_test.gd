extends "../.ludwright/contract/wright_test.gd"
# Checks: The river carries the boat downstream
# With no key held, the boat sails on: over one second, `progress.distance` rises by about
# `progress.speed`, within a fifth either way.

var start_distance := -1.0  # where the boat was when the second began
var frames := 0


func plan() -> void:
	checkpoint("START", valid_state, 60)
	checkpoint("READY", func(): return state.session_active and state.input_enabled, 300)
	checkpoint("PROGRESS", one_second, 120)


func one_second() -> bool:
	if start_distance < 0:
		start_distance = state.progress.distance
	frames += 1
	if frames < 60:
		return false
	var sailed: float = state.progress.distance - start_distance
	return absf(sailed - state.progress.speed) <= state.progress.speed * 0.2 and state.progress.speed > 0
