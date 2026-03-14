extends Node2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass
	
func _draw() -> void:
	# bg
	draw_rect(Rect2(0, 0, Game.WINDOW_SIZE.x, Game.WINDOW_SIZE.y), Color.BLACK)
	
	# vertical lines
	for i in Game.GRID_SIZE.x:
		draw_line(Vector2(i*Game.CELL_SIZE.x, 0), Vector2(i*Game.CELL_SIZE.x, Game.WINDOW_SIZE.y), Color.WHITE)
	
	# horizontal lines
	for i in Game.GRID_SIZE.y:
		draw_line(Vector2(0, i*Game.CELL_SIZE.y), Vector2(Game.WINDOW_SIZE.x, i*Game.CELL_SIZE.y), Color.WHITE)	
