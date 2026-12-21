// Checks: Play starts
// play_test.gd's plan, played in a browser: the title gives way to play by itself. A browser reads
// the state only every few frames, and the river flows from play's first frame, so the distance
// may be past 0 by the first read: here it must be under one second of sailing.
module.exports = async ({ checkpoint, validState }) => {
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => s.screen === "play" && s.session_active && s.input_enabled &&
    s.progress.distance < s.progress.speed && s.progress.fish === 0 && s.progress.lives === 3, 10);
};
