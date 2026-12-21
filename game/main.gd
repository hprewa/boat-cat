extends Node2D
# Boat Cat, from design.md: the title, then play, with the cat in its boat on the river,
# `move_left` and `move_right` steering it, the river carrying it downstream, fish to catch, and
# every value of the brief published. The rocks, the speed-up, and winning and losing come in
# stage 4, one pending test at a time.

const TITLE_FRAMES := 90  # a second and a half of title, then play starts by itself
const STEER_SPEED := 600.0  # how fast the boat steers across the river, in pixels a second
const LEFT_EDGE := 80.0  # the river's edges, as the brief says
const RIGHT_EDGE := 1200.0
const RIVER_LENGTH := 600.0  # metres to the dock
const START_SPEED := 10.0  # metres a second
const PIXELS_PER_METRE := 20.0  # how far down the screen things float for each metre sailed
const BOAT_LINE := 560.0  # the boat's top edge: a fish that reaches it is caught or gone
const FISH_TOP := -40.0  # where a fish appears, just above the screen
const CATCH_REACH := 60.0  # how close the boat must be to a fish to catch it, in pixels

var frames := 0
var screen := "title"
var boat_x := 640.0
var distance := 0.0
var speed := START_SPEED
var next_rock_x := 640.0  # no rocks yet, so the middle
var next_fish_x := 640.0  # where the fish now floating down will reach the boat's line
var fish_y := FISH_TOP
var fish := 0
var lives := 3

@onready var state = $WrightState
var rng := RandomNumberGenerator.new()


func _physics_process(delta):
	frames += 1
	if screen == "play":
		distance += speed * delta  # the river carries the boat downstream
	if screen == "title" and frames >= TITLE_FRAMES:
		screen = "play"
	if screen == "play":
		var steer := 0.0
		if holding_left():
			steer -= 1.0
		if holding_right():
			steer += 1.0
		boat_x = clampf(boat_x + steer * STEER_SPEED * delta, LEFT_EDGE, RIGHT_EDGE)
		float_fish(delta)
	$Boat.position.x = boat_x - $Boat.size.x / 2
	$Fish.visible = screen == "play"
	$Fish.position = Vector2(next_fish_x - $Fish.size.x / 2, fish_y)
	$Label.text = "Boat Cat" if screen == "title" else "Fish %d   Lives %d   %d of %d m" % [fish, lives, distance, RIVER_LENGTH]
	state.publish({
		"screen": screen,
		"session_active": screen == "play",
		"input_enabled": screen == "play",
		"progress": {"boat_x": snappedf(boat_x, 0.1), "distance": snappedf(distance, 0.01), "river_length": RIVER_LENGTH,
			"speed": speed, "next_rock_x": next_rock_x, "next_fish_x": next_fish_x, "fish": fish,
			"lives": lives},
	})


# The left arrow or A, or a finger or the mouse held on the left half of the game.
func holding_left() -> bool:
	if Input.is_action_pressed("move_left"):
		return true
	return Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and get_viewport().get_mouse_position().x < 640.0


# The right arrow or D, or a finger or the mouse held on the right half of the game.
func holding_right() -> bool:
	if Input.is_action_pressed("move_right"):
		return true
	return Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and get_viewport().get_mouse_position().x >= 640.0


# The fish floats down with the river. At the boat's line it's caught if the boat is under it, and
# either way the next fish appears at the top, somewhere across the river.
func float_fish(delta: float) -> void:
	fish_y += speed * PIXELS_PER_METRE * delta
	if fish_y < BOAT_LINE:
		return
	if absf(next_fish_x - boat_x) <= CATCH_REACH:
		fish += 1
	fish_y = FISH_TOP
	next_fish_x = rng.randf_range(LEFT_EDGE, RIGHT_EDGE)
