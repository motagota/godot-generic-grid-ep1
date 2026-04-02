# generic-grid-ep-1

A small Godot 4.6 prototype for building reusable 2D grid helpers.

The project currently includes:

- `GridCoord.gd`: integer grid coordinates, cardinal directions, index conversion, and Manhattan distance.
- `GridMath.gd`: coordinate conversion helpers for grid cell <-> world position math.
- `JESGridMap.gd`: a lightweight grid wrapper that stores width, height, and cell size.
- `TestScene.tscn`: a simple scene that draws a `40 x 30` grid and prints the hovered cell coordinate.

## Requirements

- Godot `4.6`

## Run

1. Open the folder in Godot.
2. Run the project.
3. Move the mouse over the test scene to see grid coordinates printed to the output panel.

## Example

```gdscript
var grid := JESGridMap.new(40, 30, Vector2(10, 10))
var cell := grid.world_to_cell(Vector2(42, 18))
var world := grid.cell_to_world(GridCoord.new(3, 4))
var inside := grid.in_bounds(cell)
```

## Notes

- The main scene is `TestScene.tscn`.
- Grid cells are converted using cell-center positions.
- `.godot/`, `/android/`, and `*.tmp` files are ignored by Git.
