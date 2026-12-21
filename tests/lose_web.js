// Checks: Losing every life loses
// lose_test.gd's plan, played in a browser: the boat steers into every rock.
const steering = require("./boat.js");

module.exports = async (play) => {
  const { checkpoint, validState } = play;
  const { moveBoatTo } = steering(play);
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => s.session_active && s.input_enabled, 10);
  await checkpoint("COMPLETION", async (s) => {
    await moveBoatTo(s, s.progress.next_rock_x);
    return s.progress.lives === 0 && s.screen === "lost" && !s.session_active;
  }, 50);
};
