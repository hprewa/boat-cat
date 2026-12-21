// Checks: A rock that reaches the boat costs a life
// hit_rock_test.gd's plan, played in a browser: the boat steers into where the next rock will be.
const steering = require("./boat.js");

module.exports = async (play) => {
  const { checkpoint, validState } = play;
  const { moveBoatTo } = steering(play);
  let before = null; // the counts when this try began
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => s.session_active && s.input_enabled, 10);
  await checkpoint("PROGRESS", async (s) => {
    if (!before) before = { ...s.progress };
    await moveBoatTo(s, s.progress.next_rock_x);
    return s.progress.lives === before.lives - 1;
  }, 20);
};
