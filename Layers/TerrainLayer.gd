class_name TerrainLayer
extends IGridLayer

const FLAG_NONE         :=0
const FLAG_WATER        :=1 << 0 # 1
const FLAG_CLIFF        :=1 << 1 # 2
const FLAG_ROAD         :=1 << 2 # 4
const FLAG_FOREST       :=1 << 3 # 8
const FLAG_SHALLOW      :=1 << 4 # 16
const FLAG_IMPASSABLE   :=1 << 5 # 32

var _tile_id : PackedInt32Array
var _terrainHeight: PackedFloat32Array
var _flags : PackedInt32Array

func on_register(grid: JESGridMap) -> void:
    super(grid)
    var size:= _width * _height
    _tile_id = PackedInt32Array()
    _terrainHeight  = PackedFloat32Array()
    _flags = PackedInt32Array()
    
    _tile_id.resize(size)
    _terrainHeight.resize(size)
    _flags.resize(size)
    
    _tile_id.fill(0)
    _terrainHeight.fill(0.0)
    _flags.fill(0)
    
func set_tile(coord:GridCoord, tile: int, height: float=0.0, flags:int = FLAG_NONE) ->void:
    if not _in_bounds(coord):
        return
    var i := _index(coord)
    _tile_id[i]        = tile
    _terrainHeight[i]   = height
    _flags[i]           = flags
    _notify_changed(coord)
    
func get_tile_id(coord: GridCoord) ->int:
    return _tile_id[_index(coord)] if _in_bounds(coord) else -1
    
func get_height(coord: GridCoord) -> float:
    return _terrainHeight[_index(coord)] if _in_bounds(coord) else 0.0
    
func get_flags(coord: GridCoord) -> int:
    return _flags[_index(coord)] if _in_bounds(coord) else FLAG_NONE
    
func has_flag(coord: GridCoord, flag:int) -> bool:
    return ( _flags[_index(coord)] & flag) !=0 if _in_bounds(coord) else false
    
func get_data(coord:GridCoord)-> Variant:
    return get_tile_id(coord)
    
    
    
    
    
    
    
    
    
    
