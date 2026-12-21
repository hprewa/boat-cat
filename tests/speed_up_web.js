// Checks: The river gets harder
// speed_up_test.gd's plan, played in a browser: the boat dodges every rock until it is past 200
// metres, where the river flows faster than it started.
const steering = require("./boat.js");

module.exports = async (play) => {
  const { checkpoint, validState } = play;
  const { dodgeRock } = steering(play);
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => s.session_active && s.input_enabled && s.progress.speed === 10, 10);
  await checkpoint("PROGRESS", async (s) => {
    await dodgeRock(s);
    return s.progress.distance > 200 && s.progress.speed > 10;
  }, 30);
};
