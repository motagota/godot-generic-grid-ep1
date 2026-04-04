class_name LayerRegistry

var _grid: JESGridMap
var _layers: Dictionary= {}
var _update_order : Array[String] = []

func _init(grid:JESGridMap) -> void:
    _grid = grid
    
func register(key:String, layer:IGridLayer) -> void:
    if _layers.has(key):
        push_warning("LayerRegistry: overwriting '%s'" % key)
        unregister(key)
    _layers[key] = layer
    _update_order.append(key)
    layer.on_register(_grid)

func unregister(key:String)->void:
    if not _layers.has(key):
        return
    _layers[key].on_unregister()
    _layers.erase(key)
    _update_order.erase(key)
    
func get_layer(key:String) -> IGridLayer:
    if not _layers.has(key):
        push_warning("LayerRegistry: no layer '%s'" % key)
        return null
    return _layers[key]
    
func get_layer_or_null(key: String) -> IGridLayer:
    return _layers.get(key, null)

func update_all(delta:float)->void:
    for key in _update_order:
        _layers[key].update(delta)
        
func notify_cell_changed(coord:GridCoord, source_key:String = "") -> void:
    for key in _update_order:
        if key == source_key:
            continue
        _layers[key].on_cell_changed(coord)  

func notify_region_changed(coords:Array[GridCoord], source_key: String ="")->void:
    for key in _update_order:
        if key == source_key:
            continue
        var layer: IGridLayer = _layers[key]
        for coord in coords:
            layer.on_cell_changed(coord)
