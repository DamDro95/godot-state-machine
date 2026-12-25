# Godot 4 state machine

The sample project from the video tutorial: a 3D character controller built as a state machine in Godot 4.

- `playerx.gd`: the "before" version, with true/false flags for every action.
- `player.gd`: the player, which runs the machine with a single `change_state` function.
- `states/`: the `State` base class (`state.gd`) and one script per state: Idle, Run, Jump, Attack and Dash.

## Controls

- Move: W A S D
- Jump: Space
- Attack: left mouse button
- Dash: Shift

## Running it

Open `project.godot` in Godot 4 and press F5.

Character model and animations: Universal Animation Library by Quaternius.
