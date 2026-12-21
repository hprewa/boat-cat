// Checks: The river carries the boat downstream
// river_flow_test.gd's plan, played in a browser: over one second, the distance rises by about the
// river's speed, within a fifth either way (a browser's second is measured by its clock).
module.exports = async ({ checkpoint, validState }) => {
  let start = null; // [distance, time] when the second began
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => s.session_active && s.input_enabled, 10);
  await checkpoint("PROGRESS", (s) => {
    const now = Date.now();
    if (!start) start = [s.progress.distance, now];
    const seconds = (now - start[1]) / 1000;
    if (seconds < 1) return false;
    const perSecond = (s.progress.distance - start[0]) / seconds;
    return s.progress.speed > 0 && Math.abs(perSecond - s.progress.speed) <= s.progress.speed * 0.2;
  }, 5);
};
