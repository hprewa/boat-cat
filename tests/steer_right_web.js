// Checks: Holding `move_right` steers the boat right
// steer_right_test.gd's plan, played in a browser with the right arrow, or on a phone with a finger
// held on the right half of the game.
module.exports = async ({ checkpoint, validState, hold, touch, phone }) => {
  let startX = 0;
  let lastX = null;
  let still = 0; // reads in a row with the boat where it was
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => {
    startX = s.progress.boat_x;
    return s.session_active && s.input_enabled;
  }, 10);
  if (phone) await touch(0.75, 0.5);
  else await hold("move_right");
  await checkpoint("PROGRESS", (s) => s.progress.boat_x > startX, 5);
  await checkpoint("PROGRESS", (s) => {
    still = s.progress.boat_x === lastX ? still + 1 : 0;
    lastX = s.progress.boat_x;
    return still >= 5 && s.progress.boat_x === 1200;
  }, 15);
};
