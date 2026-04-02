extends Node2D

var grid: JESGridMap

func _ready() -> void:
    grid = JESGridMap.new(40,30, Vector2(10,10))
    grid.register_layer("debug", PrintLayer.new())
    
    
func _draw()-> void:
    var cs := grid.cell_size
    
    for y in grid.height:
        for x in grid.width:            
            var coord := GridCoord.new(x,y)
            var pos := grid.cell_to_world(coord) - cs * 0.5
            var c := Color.REBECCA_PURPLE if ( x+y) %2 ==0 else Color.AQUA
            draw_rect(Rect2(pos,cs),c )

func _input(event: InputEvent) -> void:
    if event is InputEventMouseButton and event.pressed:
        var coord := grid.world_to_cell(get_global_mouse_position())
        grid.notify_changed(coord)
        
    if event is InputEventMouseMotion:
        var coord := grid.world_to_cell( get_global_mouse_position())
        if grid.in_bounds(coord):
            print(coord)
        queue_redraw()
        
