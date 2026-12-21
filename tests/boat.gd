extends "../.ludwright/contract/wright_test.gd"
# What Boat Cat's tests that steer share: they extend this file, which extends the base.

var held := ""  # the control held down now, if any


# Holds the control that brings the boat to x, and lets go once it's there.
func move_boat_to(x: float) -> void:
	var want := ""
	if state.progress.boat_x < x - 10:
		want = "move_right"
	elif state.progress.boat_x > x + 10:
		want = "move_left"
	if want == held:
		return
	if held != "":
		release(held)
	if want != "":
		press(want)
	held = want


# Steers to the far side of the river from where the next rock will reach the boat's line.
func dodge_rock() -> void:
	move_boat_to(1200.0 if state.progress.next_rock_x < 640 else 80.0)
