class_name JESGridMap

var width       : int
var height      : int
var cell_size   : Vector2
var coords:  CoordMath

var layers: LayerRegistry

func _init( w:int , h: int , cs:Vector2)->void:
    width =w ;
    height =h
    cell_size = cs
    coords = CoordMath.new(cs)
    layers = LayerRegistry.new(self)

func register_layer( key:String, layer:IGridLayer) -> void:
    layers.register(key, layer)
    
func get_layer(key:String)->IGridLayer:
    return layers.get_layer(key)
    
func notify_changed(coord:GridCoord, source_key:String="")->void:
    layers.notify_cell_changed(coord, source_key)

func tick(delta:float)->void:
    layers.update_all(delta)
    
func world_to_cell(pos: Vector2)->GridCoord:
    return coords.world_to_cell(pos)
    
func cell_to_world(coord: GridCoord) -> Vector2:
    return coords.cell_to_world(coord)
    
func in_bounds(coord: GridCoord) -> bool:
    return coords.in_bounds(coord, width, height)
    
