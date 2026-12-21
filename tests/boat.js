// What Boat Cat's web tests that steer share. steering(play) gives moveBoatTo(s, x), which holds
// the control that brings the boat to x (on a phone, a finger on that half of the game) and lets
// go there, and dodgeRock(s), which steers to the far side from the next rock. In a browser a
// change of input arrives a few frames late, a finger more than a key, and the boat goes on moving
// meanwhile: about as far as it went since the last read. So it lets go that much early.
module.exports = ({ hold, release, touch, lift, phone }) => {
  let held = "";
  let lastX = null;
  const moveBoatTo = async (s, x) => {
    const boatX = s.progress.boat_x;
    const early = lastX === null ? 0 : Math.abs(boatX - lastX);
    lastX = boatX;
    const want = boatX < x - 10 - early ? "move_right" : boatX > x + 10 + early ? "move_left" : "";
    if (want === held) return;
    if (phone) {
      if (want) await touch(want === "move_right" ? 0.75 : 0.25, 0.5);
      else await lift();
    } else {
      if (held) await release(held);
      if (want) await hold(want);
    }
    held = want;
  };
  const dodgeRock = (s) => moveBoatTo(s, s.progress.next_rock_x < 640 ? 1200 : 80);
  return { moveBoatTo, dodgeRock };
};
