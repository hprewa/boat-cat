// Checks: Reaching the dock wins
// win_test.gd's plan, played in a browser: the boat dodges every rock until it reaches the dock.
const steering = require("./boat.js");

module.exports = async (play) => {
  const { checkpoint, validState } = play;
  const { dodgeRock } = steering(play);
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => s.session_active && s.input_enabled, 10);
  await checkpoint("COMPLETION", async (s) => {
    await dodgeRock(s);
    return s.progress.distance === s.progress.river_length && s.screen === "won" && !s.session_active;
  }, 60);
};
