extends Node2D

var grid: JESGridMap
@onready var terrain_renderer :Node2D = $TerrainRenderer

var terrain: TerrainLayer
var passability : PassabilityLayer

func _ready() -> void:
    grid = JESGridMap.new(40,30, Vector2(10,10))
    grid.register_layer("debug", PrintLayer.new())    
    
    terrain = TerrainLayer.new()
    grid.register_layer("terrain", terrain)
    passability = PassabilityLayer.new()
    grid.register_layer("passability", passability)
       
    
    
    _generate_terrain()
    
    terrain_renderer.setup(grid)
    
    _queue_redraw_all()
    
    

func _generate_terrain()->void:
    var terrain: TerrainLayer = grid.get_layer("terrain")
    for y in grid.height:
        for x in grid.width:
            var c := GridCoord.new(x,y)
            if x >= 20 and x <=23:
                terrain.set_tile(c,1 ,0.0, TerrainLayer.FLAG_WATER)
            elif y==4:
                terrain.set_tile(c,3, 0.0, TerrainLayer.FLAG_ROAD)
            else:
                terrain.set_tile(c,0,0.0, TerrainLayer.FLAG_NONE)
                

func _input(event: InputEvent) -> void:
    if event is InputEventMouseButton and event.pressed:
        var coord := grid.world_to_cell(get_global_mouse_position())
        grid.notify_changed(coord)
        
    if event is InputEventMouseMotion:
        var coord := grid.world_to_cell( get_global_mouse_position())
        if grid.in_bounds(coord):
            print(coord)
        queue_redraw()
        
    if event is InputEventKey and event.pressed:
        var coord:= grid.world_to_cell(get_global_mouse_position())
        match event.keycode:
            KEY_1: terrain.set_tile(coord, 0, 0.0, TerrainLayer.FLAG_NONE)
            KEY_2: terrain.set_tile(coord, 1, 0.0, TerrainLayer.FLAG_NONE)
            KEY_3: terrain.set_tile(coord, 2, 0.0, TerrainLayer.FLAG_NONE)
            KEY_B:
                passability.register_blocker("buildings")
                passability.set_blocker("buildings", coord,true)
        terrain_renderer.queue_redraw()
            
        
func _queue_redraw_all()->void:
    terrain_renderer.queue_redraw()
    
        
