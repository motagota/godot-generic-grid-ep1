class_name PrintLayer
extends IGridLayer

func on_cell_changed(coord: GridCoord)->void:
    print("Cell changed: ", coord)
    
func get_data(coord: GridCoord)-> Variant:
    return null
