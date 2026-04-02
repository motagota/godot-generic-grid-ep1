class_name CoordMath

var _cell_size: Vector2
var _origin: Vector2

func _init( cell_size: Vector2, origin: Vector2 = Vector2.ZERO) -> void:
    _cell_size = cell_size
    _origin = origin

func world_to_cell(world_pos: Vector2) -> GridCoord:
    var local := world_pos - _origin
    return GridCoord.new(
        int(floorf(local.x/_cell_size.x)),
        int(floorf(local.y/_cell_size.y))
    )
    
func cell_to_world( coord: GridCoord) -> Vector2:
    return _origin + Vector2(
        (coord.x+0.5) * _cell_size.x,
        (coord.y+0.5) * _cell_size.y
    )
    
func in_bounds( coord: GridCoord, grid_w : int, grid_h: int) -> bool:
    return coord.x >= 0 and coord.y >= 0 and coord.x < grid_w and coord.y < grid_h
    
func cardinal_neighbours(  coord: GridCoord, grid_w: int, grid_h: int) -> Array[GridCoord]:
    var out: Array[GridCoord] = []
    for d in GridCoord.CARDINAL_DIRS:
        var n:= coord.add_dir(d)
        if in_bounds(n, grid_w, grid_h):
            out.append(n)
    return out
    
