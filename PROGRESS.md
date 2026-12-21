# Progress

Where Boat Cat stands, step by step. Read "Now" first. Every step's branch updates this file before
its pull request, so poclooker-lgtm's merge approves the step and records it at once. Under each done
step, an indented line gives its evidence. Items that name poclooker-lgtm are theirs to do. PLAN.md has
what each part builds; DECISIONS.md has the reasons.

## Now

- Last step: 2.4 Stage 4 Feature loop, passes 4 to 7: rocks, the speed-up, winning and losing (this pull request, a commit each).
- Next step: 2.5 Gate: poclooker-lgtm plays the whole game.
- Waiting on poclooker-lgtm: play the dev build, on a phone too, and merge this pull request.
- Dev builds: https://hprewa.github.io/boat-cat/ lists every branch's build.
- Runs: https://hprewa.github.io/boat-cat/evaluator/ has every CI run.
- Prod: https://hprewa.itch.io/boat-cat serves 207537d, the hello world.

## Part 1: Start

Status: done. Done when, and poclooker-lgtm's gate: PLAN.md.

- [x] 1.1 Set up the game's repo: its project files, CI at a pinned Ludwright, dev builds on GitHub Pages, and a hello world with its test
  - Pull request #1. Ludwright's onboarding wrote the repo's first files from its starter (`onboard.py files`, Ludwright at f8e984d): the project files, ludwright.json with the person and their choices, CI calling Ludwright's game workflow at that commit, and the hello world, a Godot 4.8 project that says hello, with its test and web twin. CI's run on this branch plays the test headless and in a browser, with the keyboard and on a phone, and publishes the first dev build. Merged 2026-12-21 (d482b34), with green CI: game / tests, web, dev; no prod yet, since ludwright.json named no itch.io page. poclooker-lgtm then turned on GitHub Pages, stored BUTLER_API_KEY and protected main (gates.py ruleset: pull requests only, green checks required).
- [x] 1.2 Hello world: a change of the person's own to the greeting, with the game's itch.io page named in ludwright.json, taken branch, dev link, merge, itch.io
  - Pull request #2. The greeting is poclooker-lgtm's own, "Boat Cat is setting sail!" (`GREETING` in game/main.gd); ludwright.json names the itch.io page, https://hprewa.itch.io/boat-cat, so main's merge sends the game there; the README has a "Play it" line. Merged 2026-12-21 (b3104fa), with green CI; prod: itch.io serves b3104fa, and onboarding's check passed, 9 of 9.
- [x] 1.3 Gate: poclooker-lgtm plays the hello world on its itch.io page, on a phone too
  - 2026-12-21: poclooker-lgtm played it at https://hprewa.itch.io/boat-cat on a computer and a phone: "it works at both places".

## Part 2: Make the game

Status: in progress. Done when, and poclooker-lgtm's gate: PLAN.md.

- [x] 2.1 Stage 1 Brief: the game's one-page design, design.md, from the idea in plain words
  - Pull request #3. design.md from poclooker-lgtm's idea, "a 2d game in which a cat is sitting in the boat and we can move it left and right on a river", with the usual answers to the brief's seven questions (they said "you pick"), each marked *(guessed)*: reach the dock at 600 metres to win, 3 lives lost to rocks, fish for score, the river speeding up from 200 metres. `stages.py brief` passes: 2 controls, 9 published values, 10 mechanics with checks. poclooker-lgtm approved it and merged 2026-12-21 (207537d), with green CI; prod serves 207537d.
- [x] 2.2 Stage 2 Tests first: a test and its web twin for each mechanic of the brief, all pending
  - Pull request #4. A headless test and its web twin for each of design.md's 10 mechanics, in its order (title, play, steer_left, steer_right, river_flow, catch_fish, hit_rock, speed_up, win, lose), with the steering they share in tests/boat.gd and tests/boat.js; all 10 pending in ludwright.json, and the hello world's test and twin taken out. `stages.py tests-first` passes: title fails at START, the other 9 at READY, as they should on the hello world. poclooker-lgtm approved them and merged 2026-12-21 (cdda28c), with green CI.
- [x] 2.3 Stage 3 Walking skeleton: the game's first code, booting clean, with the player, one control and every value of the brief published
  - Pull request #5. The hello world's scene gives way to Boat Cat's skeleton, in shapes: a 1280 by 720 river with banks, the boat with the cat in it, the title for a second and a half, then play; `move_left` (the left arrow or A, or a finger or the mouse on the left half) steers the boat to the left edge, 80; every progress value of design.md is published, at its starting value. `stages.py walking-skeleton` passes: a clean boot, title and play pass, and the 7 still pending fail at their checkpoints. steer_left passes too, as the one control's own mechanic, and moves to `"tests"` with title and play. poclooker-lgtm approved it and merged 2026-12-21 (8a80119), with green CI.
- [x] 2.4 Stage 4 Feature loop: one mechanic a step, the next pending test each time; each pass adds its evidence line here, and the one that leaves nothing pending ticks it
  - Pass 1, pull request #6: "Holding `move_right` steers the boat right". `move_right` (the right arrow or D, or a finger or the mouse on the right half) steers the boat to the right edge, 1200, the same way and speed as left. steer_right passes and moves to `"tests"`; `stages.py feature-loop` passes: 4 of 10 mechanics built, the 6 pending fail at their checkpoints. Merged 2026-12-21 (75b0a75), with green CI.
  - A fix to stage 2's tests, its own step, pull request #8: play_web.js read `progress.distance === 0` at READY, which a browser, reading the state every few frames, misses once the river flows (pass 2's CI saw 87.5). It now takes a distance under one second of sailing, `progress.distance < progress.speed`; play_test.gd, which reads every frame, keeps 0. Merged 2026-12-21 (50282eb), with green CI.
  - Pass 2, pull request #7: "The river carries the boat downstream". During play, `progress.distance` rises by `progress.speed`, 10 metres a second, and the top line counts the metres. river_flow passes and moves to `"tests"`; `stages.py feature-loop` passes: 5 of 10 mechanics built, the 5 pending fail at their checkpoints. Merged 2026-12-21 (681a08c), with green CI.
  - Pass 3, pull request #9: "A fish that reaches the boat is caught". One fish at a time floats down the river, at the river's speed (20 pixels a metre, so about 3 seconds from the top), from somewhere across it, `progress.next_fish_x`; at the boat's line it's caught if the boat is within 60 pixels, adding 1 to `progress.fish`, and either way the next one appears. catch_fish passes and moves to `"tests"`; `stages.py feature-loop` passes: 6 of 10 mechanics built, the 4 pending fail at their checkpoints. Merged 2026-12-21 (b74a182), with green CI.
  - Pass 4, this pull request: "A rock that reaches the boat costs a life". One rock at a time floats down the river the same way as the fish, from `progress.next_rock_x`; at the boat's line it costs a life if it touches the boat, within 70 pixels (60 at first, which missed rocks that touched the boat's edge; and the rock, dark grey at first, is now near black, as it was hard to see on the river), and the next one waits about 2 seconds above the screen (the first, about 4). `progress.lives` stops at 0 until losing is built. hit_rock passes and moves to `"tests"`; `stages.py feature-loop` passes: 7 of 10 mechanics built, the 3 pending fail at their checkpoints.
  - Pass 5, this pull request too, as poclooker-lgtm asked for the last passes on one branch, a commit each: "The river gets harder". Past 200 metres the river flows at 16 metres a second instead of 10, and a rock waits 150 pixels above the screen instead of 400, so they come closer together; the dock comes about 45 seconds in, inside the win test's 50. speed_up passes and moves to `"tests"`; `stages.py feature-loop` passes: 8 of 10 mechanics built, the 2 pending fail at their checkpoints.
  - Pass 6, this pull request too: "Reaching the dock wins". At 600 metres the boat stops at the dock, `progress.distance` stays at 600, `screen` is `"won"` and play ends, and the top line says "Boat Cat made it home! You win!" with the fish caught. win passes, in about 47 seconds of the runner's 60, and moves to `"tests"`; `stages.py feature-loop` passes: 9 of 10 mechanics built, lose still pending and failing at COMPLETION.
  - Pass 7, this pull request too: "Losing every life loses". The rock that takes the third life ends the game: `screen` is `"lost"`, play ends, and the top line says "Shipwrecked! Game over." with the fish caught. lose passes and moves to `"tests"`; `stages.py feature-loop` passes: 10 of 10 mechanics built, nothing pending, and `game.py test` passes all 10. That ticks 2.4. Neither end screen goes back to the title yet: reload the page to play again.
- [ ] 2.5 Gate: poclooker-lgtm plays the whole game
