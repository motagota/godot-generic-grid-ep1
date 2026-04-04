extends Node2D

const TILE_COLORS :=[
    Color(0.35, 0.55,0.25),
    Color(0.18, 0.35, 0.74),
    Color(0.15,0.38,0.10),
    Color(0.55,0.50,0.38)
]

var _grid: JESGridMap
var _terrain: TerrainLayer
var _passability: PassabilityLayer

func setup(grid: JESGridMap)->void:
    _grid = grid
    _terrain = grid.get_layer("terrain")
    _passability = grid.get_layer("passability")
    queue_redraw()

func _draw() -> void:
    if not _grid:
        return
    var cs:= _grid.cell_size
    for y in _grid.height:
        for x in _grid.width:
            var coord := GridCoord.new(x,y)
            var pos := _grid.cell_to_world(coord) - cs * 0.5
            var id := _terrain.get_tile_id(coord)
            var col :Color = TILE_COLORS[clampi(id, 0, TILE_COLORS.size()-1)]
            draw_rect(Rect2(pos, cs), col)
            if not _passability.is_walkable(coord):
                draw_rect(Rect2(pos,cs), Color(0,0,0,0.35))
