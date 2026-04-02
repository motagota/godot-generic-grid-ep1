class_name IGridLayer

var _grid   : JESGridMap = null
var _width  : int = 0
var _height  : int = 0

func on_register(grid: JESGridMap) -> void:
    _grid   = grid
    _width  = grid.width
    _height = grid.height
    
func on_cell_changed(_coord: GridCoord)->void:
    pass
    
func update(_delta: float) -> void:
    pass
    
func on_unregister() -> void:
    _grid = null
    
func get_data(_coord: GridCoord)-> Variant:
    return null
    
func _index(coord:GridCoord)->int:
    return coord.to_index(_width)
    
func _in_bounds(coord: GridCoord)->bool:
    return coord.x >= 0 and coord.y>=0 and coord.x < _width and coord.y < _height
    
func _notify_changed( coord : GridCoord) -> void:
    if _grid:
        _grid.layers.noptify_cell_changed(coord)
    
