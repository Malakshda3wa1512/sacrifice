extends Node2D

var player_pos = Vector2(200, 200)
var enemy_pos = Vector2(500, 200)
var sacrifice_done = false

@onready var label := Label.new()

func _ready():
	# نضيف عنصر نص (Label) لعرض الجملة بدل draw_string
	label.text = ""
	label.position = Vector2(150, 300)
	add_child(label)
	queue_redraw()

func _process(delta):
	if not sacrifice_done:
		if Input.is_action_pressed("ui_right"):
			player_pos.x += 100 * delta
		elif Input.is_action_pressed("ui_left"):
			player_pos.x -= 100 * delta
		elif Input.is_action_pressed("ui_up"):
			player_pos.y -= 100 * delta
		elif Input.is_action_pressed("ui_down"):
			player_pos.y += 100 * delta

		if player_pos.distance_to(enemy_pos) < 50 and Input.is_action_just_pressed("ui_accept"):
			sacrifice_done = true
			label.text = "You sacrificed yourself!"

	queue_redraw()

func _draw():
	draw_circle(player_pos, 20, Color(0, 0, 1))
	draw_circle(enemy_pos, 20, Color(1, 0, 0))
