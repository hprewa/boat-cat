extends Node2D
# Boat Cat, from design.md: the title, then play, with the cat in its boat on the river,
# `move_left` and `move_right` steering it, the river carrying it downstream, fish to catch, rocks
# that cost a life, a river that gets harder from 200 metres, the dock at its end to win, losing
# when the cat's 3 lives are gone, and every value of the brief published.

const TITLE_FRAMES := 90  # a second and a half of title, then play starts by itself
const STEER_SPEED := 600.0  # how fast the boat steers across the river, in pixels a second
const LEFT_EDGE := 80.0  # the river's edges, as the brief says
const RIGHT_EDGE := 1200.0
const RIVER_LENGTH := 600.0  # metres to the dock
const START_SPEED := 10.0  # metres a second
const HARDER_FROM := 200.0  # metres: from here the river flows faster and rocks come closer together
const HARDER_SPEED := 16.0  # metres a second: the dock at 600 metres comes about 45 seconds in
const HARDER_ROCK_GAP := 150.0  # how far above the screen a rock waits once it's harder
const PIXELS_PER_METRE := 20.0  # how far down the screen things float for each metre sailed
const BOAT_LINE := 560.0  # the boat's top edge: a fish that reaches it is caught or gone
const FISH_TOP := -40.0  # where a fish appears, just above the screen
const CATCH_REACH := 60.0  # how close the boat must be to a fish to catch it, in pixels
const ROCK_TOP := -40.0  # where a rock appears, just above the screen
const ROCK_GAP := 400.0  # how far above the screen a rock waits before it appears: about 2 seconds
const HIT_REACH := 70.0  # how close the boat must be to a rock to hit it, in pixels: any touch
# counts, since the boat is 80 pixels wide and a rock 60

var frames := 0
var screen := "title"
var boat_x := 640.0
var distance := 0.0
var speed := START_SPEED
var next_rock_x := 640.0  # where the rock now floating down will reach the boat's line
var rock_y := ROCK_TOP - 2 * ROCK_GAP  # the first rock comes a little later than the first fish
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
		if distance > HARDER_FROM:
			speed = HARDER_SPEED
		if distance >= RIVER_LENGTH:
			distance = RIVER_LENGTH  # the boat stops at the dock
			screen = "won"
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
		float_rock(delta)
	$Boat.position.x = boat_x - $Boat.size.x / 2
	$Fish.visible = screen == "play"
	$Fish.position = Vector2(next_fish_x - $Fish.size.x / 2, fish_y)
	$Rock.visible = screen == "play"
	$Rock.position = Vector2(next_rock_x - $Rock.size.x / 2, rock_y)
	$Label.text = label_text()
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


# The rock floats down with the river too. At the boat's line it costs a life if the boat is on it,
# and either way the next rock waits a moment above the screen, somewhere across the river.
func float_rock(delta: float) -> void:
	rock_y += speed * PIXELS_PER_METRE * delta
	if rock_y < BOAT_LINE:
		return
	if absf(next_rock_x - boat_x) <= HIT_REACH:
		lives -= 1
		if lives == 0:
			screen = "lost"
			return
	rock_y = ROCK_TOP - (HARDER_ROCK_GAP if distance > HARDER_FROM else ROCK_GAP)
	next_rock_x = rng.randf_range(LEFT_EDGE, RIGHT_EDGE)


# The line at the top: the title, the counts during play, or how the game ended.
func label_text() -> String:
	match screen:
		"title":
			return "Boat Cat"
		"won":
			return "Boat Cat made it home! You win!   Fish %d" % fish
		"lost":
			return "Shipwrecked! Game over.   Fish %d" % fish
	return "Fish %d   Lives %d   %d of %d m" % [fish, lives, distance, RIVER_LENGTH]
