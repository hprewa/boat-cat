# Design: Boat Cat

## In your words

"a 2d game in which a cat is sitting in the boat and we can move it left and right on a river"

1. The goal: you pick
2. Losing: you pick
3. Controls: you pick
4. Something to collect: you pick
5. First minute: you pick
6. First real trouble: you pick
7. Keep simple or leave out: you pick

## Pitch

Steer a little boat with a cat in it left and right down a flowing river, dodging rocks and
scooping up fish, until you reach the dock at the river's end. *(guessed)*

## Core loop

- The river carries the boat downstream; rocks and fish float toward it. *(guessed)*
- Steer left and right to slip past the rocks and under the fish. *(guessed)*
- A fish adds 1 to the score; a rock knocks off one of the cat's 3 lives. *(guessed)*
- Reach the dock at 600 metres to win; lose all 3 lives and it's over, and the title comes back to start again. *(guessed)*

## First minute

The title shows the cat sitting in its boat on the river. Play starts and the river begins to
flow. The first rocks are few and far apart, and a fish drifts down early, so the player learns
to steer toward it and catches it: the score says 1. *(guessed)*

## Challenge

After about 20 seconds (200 metres), the rocks come closer together and the river speeds up, so
there's less time to pick a way between them. Each rock hit costs one of 3 lives; the third ends
the run. *(guessed)*

## Controls

| Action | Keyboard | Touch and mouse |
| --- | --- | --- |
| `move_left` | The left arrow or A, held | A finger or the mouse held on the left half of the game *(guessed)* |
| `move_right` | The right arrow or D, held | A finger or the mouse held on the right half of the game *(guessed)* |

## Win and lose

- Win: the boat reaches the dock at the end of the river, 600 metres. The screen says "Boat Cat made it home! You win!" and the game ends. *(guessed)*
- Lose: the cat's 3 lives are gone, one per rock hit. The screen says "Shipwrecked! Game over." and the game ends. *(guessed)*

## Published state

| Value | What it holds |
| --- | --- |
| `screen` | `"title"`, then `"play"`, then `"won"` or `"lost"` |
| `progress.boat_x` | Where the boat is across the river, in pixels: 640 at the start, from 80 to 1200 |
| `progress.distance` | Metres sailed downstream: 0 at the start |
| `progress.river_length` | Metres to the dock, to win: 600 |
| `progress.speed` | How fast the river flows, in metres a second: 10 at the start, faster from 200 metres |
| `progress.next_rock_x` | Where the next rock will reach the boat's line, in pixels, the same way as `progress.boat_x` |
| `progress.next_fish_x` | Where the next fish will reach the boat's line, in pixels, the same way |
| `progress.fish` | Fish caught, the score: 0 at the start |
| `progress.lives` | The cat's lives left: 3 at the start; the game ends at 0 |

## Mechanics and their checks

| Mechanic | Check, in the published state | Checkpoint |
| --- | --- | --- |
| The game boots and shows its title | The state is valid, and `screen` is `"title"` | START |
| Play starts | `screen` is `"play"`, `session_active` and `input_enabled` are true, `progress.distance` and `progress.fish` are 0, and `progress.lives` is 3 | READY |
| Holding `move_left` steers the boat left | `progress.boat_x` falls while it is held, and stops at 80 | PROGRESS |
| Holding `move_right` steers the boat right | `progress.boat_x` rises while it is held, and stops at 1200 | PROGRESS |
| The river carries the boat downstream | `progress.distance` rises by about `progress.speed` each second | PROGRESS |
| A fish that reaches the boat is caught | With the boat held at `progress.next_fish_x`, `progress.fish` goes up by 1 and `progress.lives` stays the same | PROGRESS |
| A rock that reaches the boat costs a life | With the boat held at `progress.next_rock_x`, `progress.lives` goes down by 1 | PROGRESS |
| The river gets harder | Once `progress.distance` passes 200, `progress.speed` is above 10 | PROGRESS |
| Reaching the dock wins | When `progress.distance` reaches `progress.river_length`, `screen` is `"won"` and `session_active` is false | COMPLETION |
| Losing every life loses | When `progress.lives` reaches 0, `screen` is `"lost"` and `session_active` is false | COMPLETION |

## Keep

- A 2D game, with the cat sitting in the boat *(you said)*.
- The boat moves left and right on a river *(you said)*: `move_left` and `move_right` steer `progress.boat_x`.

## Avoid

## Out of scope

- Upgrades, more levels, or a high-score table: one river first. *(guessed)*
- Online play, or two players: Ludwright makes single-player games.
