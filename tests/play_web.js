// Checks: Play starts
// play_test.gd's plan, played in a browser: the title gives way to play by itself.
module.exports = async ({ checkpoint, validState }) => {
  await checkpoint("START", validState, 60);
  await checkpoint("READY", (s) => s.screen === "play" && s.session_active && s.input_enabled &&
    s.progress.distance === 0 && s.progress.fish === 0 && s.progress.lives === 3, 10);
};
