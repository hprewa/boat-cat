# Decisions

Append-only. Newest at the bottom. Each entry: date, decision, why. CI fails if an old line
changes (Ludwright's `gates.py decisions`): to change a decision, add a new line at the bottom
that says what it replaces.

- 2026-12-21: Boat Cat is made with Ludwright, at f8e984d: CI calls Ludwright's game workflow at that commit (.github/workflows/ludwright.yml), and a newer Ludwright comes in a step of its own that changes the commit. Why: Ludwright's onboarding (stage 0) set this repo up, and a pinned commit means a change to Ludwright never changes this game's checks without a step that says so.
- 2026-12-21: The developer choices are dimension: 2D; art: AI plus packs; animation: cut-out rig; lighting: 2D lights; platform: web; rigor: light; mode: build it for me; team: solo; guidance: brief (ludwright.json, "choices"). Why: poclooker-lgtm's, in onboarding, with the default kept where they had no preference; an option Ludwright can't make yet waits until it can.
- 2026-12-21: The repo is public, and the game goes by poclooker-lgtm, a handle, not a real name. Why: GitHub Pages serves the dev builds only from a public repo on a free plan, so the code, the builds and every name in them are public.
