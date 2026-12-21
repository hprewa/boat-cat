// Checks: A fish that reaches the boat is caught
// catch_fish_test.gd's plan, played in a browser: the boat steers to where the next fish will be.
const steering = require("./boat.js");

module.exports = async (play) => {
  const { checkpoint, validState } = play;
  const { moveBoatTo } = steering(play);
  let before = null; // the counts when this try began
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => s.session_active && s.input_enabled, 10);
  await checkpoint("PROGRESS", async (s) => {
    if (!before || s.progress.lives !== before.lives) before = { ...s.progress };
    await moveBoatTo(s, s.progress.next_fish_x);
    return s.progress.fish === before.fish + 1 && s.progress.lives === before.lives;
  }, 20);
};
