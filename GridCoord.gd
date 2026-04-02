class_name GridCoord

var x: int
var y: int

func _init(p_x:int =0, p_y: int =0)->void:
    x = p_x
    y = p_y
    
func to_index( grid_width:int)->int:
    return y* grid_width + x

static func from_index( index: int, grid_width:int) -> GridCoord:
    return GridCoord.new(index% grid_width, index/grid_width)
    
const CARDINAL_DIRS: Array[Vector2i] =[
    Vector2i(0,-1), # N
    Vector2i(1,0), # E
    Vector2i(0,1), # S
    Vector2i(-1,0), # W
]

func add_dir( dir: Vector2i) -> GridCoord:
    return GridCoord.new(x+dir.x, y+ dir.y)
    
func equals(other:GridCoord) -> int:
    return x == other.x and y == other.y
    
func manhattan(other:GridCoord) -> int:
    return absi(x-other.x) + absi(y-other.y)
    
func is_valid() -> bool:
    return x>=0 and y>=0
func _to_string() -> String:
    return "(%d, %d)" %[x,y]
