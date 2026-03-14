extends Node2D

var parts: Array[Vector2] = []
var current_dir: Vector2 = Vector2.RIGHT
var next_dir: Vector2
var food_pos: Vector2

var tween_move: Tween

func _ready() -> void:
	parts.append(Vector2(0, 0))
	food_pos = move_food()
	
	tween_move = create_tween().set_loops()
	tween_move.tween_callback(move).set_delay(.1)

func _process(delta: float) -> void:
	queue_redraw()
	
func _draw() -> void:
	for part in parts:
		draw_rect(Rect2(part.x*Game.CELL_SIZE.x, part.y*Game.CELL_SIZE.y, Game.CELL_SIZE.x, Game.CELL_SIZE.y), Color.WEB_GREEN)
	
	draw_rect(Rect2(food_pos.x*Game.CELL_SIZE.x, food_pos.y*Game.CELL_SIZE.y, Game.CELL_SIZE.x, Game.CELL_SIZE.y), Color.INDIAN_RED)

func _input(event):
	if event.is_action_pressed("move_up") and current_dir != Vector2.DOWN:
		next_dir = Vector2.UP
	elif event.is_action_pressed("move_down") and current_dir != Vector2.UP:
		next_dir = Vector2.DOWN
	elif event.is_action_pressed("move_left") and current_dir != Vector2.RIGHT:
		next_dir = Vector2.LEFT
	elif event.is_action_pressed("move_right") and current_dir != Vector2.LEFT:
		next_dir = Vector2.RIGHT

func move() -> void:
	current_dir = next_dir
	if parts[0] == food_pos:
		food_pos = move_food()
		parts.append(parts.back())
		
	for i in len(parts):
		if i == 0:
			continue
		parts[len(parts)-i] = parts[len(parts)-1-i]
		
	var next_pos := Vector2(fposmod(parts[0].x+current_dir.x, Game.GRID_SIZE.x), fposmod(parts[0].y+current_dir.y, Game.GRID_SIZE.y))
	parts[0] = next_pos
	
	for i in range(1, parts.size()):
		if parts[i].x == parts[0].x and parts[i].y == parts[0].y:
			get_tree().quit()
			
func move_food() -> Vector2:
	var is_occupied = true
	var next_pos
	while is_occupied:
		next_pos = Vector2(randi_range(0, Game.GRID_SIZE.x-1), randi_range(0, Game.GRID_SIZE.y-1))
		for part in parts:
			if part.x == next_pos.x and part.y == next_pos.y:
				is_occupied = true
				break
			else:
				is_occupied = false 
	return next_pos
