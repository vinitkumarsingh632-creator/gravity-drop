extends Node3D

@onready var tiles = preload("res://tiles.tscn")
@onready var resource = preload("res://blue.tres")
var pending = []
var allTiles = []
var timerStarted = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	for z in range(-10,10,1):
		for x in range(-10,10,1):
			var newTiles = tiles.instantiate()
			newTiles.position.x = x * 1.7
			newTiles.position.z = z * 1.7
			add_child(newTiles)
			allTiles.append(newTiles)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Helper.gameStarted and !timerStarted):
		timerStarted = true
		$bot.start()
		

func _on_bot_timeout() -> void:
	
	var randomValue = randi_range(0,allTiles.size()-1)
	var randomTiles = allTiles[randomValue]
	pending.append(randomTiles)
	print("randomValue")
	randomTiles.get_node("tile").set_surface_override_material(0,resource)
