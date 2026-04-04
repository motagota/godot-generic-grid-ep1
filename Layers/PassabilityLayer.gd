class_name PassabilityLayer
extends IGridLayer

var tarrain_costs: Dictionary = {
    TerrainLayer.FLAG_NONE          : 1.0,
    TerrainLayer.FLAG_ROAD          : 0.6,
    TerrainLayer.FLAG_FOREST        : 1.5,
    TerrainLayer.FLAG_SHALLOW       : 2.0,
    TerrainLayer.FLAG_WATER         : INF,
    TerrainLayer.FLAG_CLIFF         : INF,
    TerrainLayer.FLAG_IMPASSABLE    : INF,
}

var _walkable : PackedByteArray
var _cost: PackedFloat32Array
var _blockers: Dictionary = {}

func on_register(grid: JESGridMap) -> void:
    super(grid)
    var size := _width * _height
    _walkable = PackedByteArray()
    _cost = PackedFloat32Array()
    _walkable.resize(size)
    _cost.resize(size)
    _walkable.fill(1)
    _cost.fill(1.0)

    for y in _height:
        for x in _width:
            _recompute_cell(GridCoord.new(x, y))

func on_cell_changed(coord:GridCoord)->void:
    if not _in_bounds(coord):
        return
    _recompute_cell(coord)

func _recompute_cell(coord:GridCoord)->void:
    var i:= _index(coord)
    
    for key in _blockers:
        if _blockers[key][i] != 0:
            _walkable[i]=0
            _cost[i] = INF
            return
    
    var terrain: TerrainLayer = _grid.layers.get_layer_or_null("terrain")
    if terrain == null:
        _walkable[i] =1
        _cost[i] =1.0
        return
    
    var flags:=terrain.get_flags(coord)
    var cost:= _cost_from_flags(flags)
    _cost[i] = cost
    _walkable[i] =0 if cost == INF else 1    


func register_blocker(key:String) -> void:
    var arr := PackedByteArray()
    arr.resize(_width*_height)
    arr.fill(0)
    _blockers[key]=arr
    
func unregister_blocker(key:String) -> void:
    _blockers.erase(key)
    
func set_blocker(key:String, coord:GridCoord, blocked:bool)->void:
    if not _blockers.has(key) or not _in_bounds(coord):
        return
    _blockers[key][_index(coord)] =1 if blocked else 0
    _recompute_cell(coord)
    
func _cost_from_flags(flags:int)-> float:
    var cost := float(tarrain_costs.get(TerrainLayer.FLAG_NONE, 1.0))

    if flags == TerrainLayer.FLAG_NONE:
        return cost

    for flag: int in tarrain_costs.keys():
        if flag == TerrainLayer.FLAG_NONE:
            continue
        if (flags & flag) == 0:
            continue

        var flag_cost := float(tarrain_costs[flag])
        if flag_cost == INF:
            return INF
        cost *= flag_cost

    return cost
    
func is_walkable(coord:GridCoord)-> bool:
    if not _in_bounds(coord):
        return false
    return _walkable[_index(coord)]
        
    
