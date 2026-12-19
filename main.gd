extends Node3D

@onready var tiles = preload("res://tiles.tscn")
@onready var resource = preload("res://blue.tres")
var pending = []
var allTiles = []
var timerStarted = false
# Called when the node enters the scene tree for the first time.
func _hide_welcome():
	$"layer/level".visible = false
func _ready() -> void:
	get_tree().create_timer(2).timeout.connect(_hide_welcome)
	for z in range(-1 * (Helper.levConfig[Helper.level - 1].z),Helper.levConfig[Helper.level - 1].z,1):
		for x in range(-1 *( Helper.levConfig[Helper.level - 1].x),Helper.levConfig[Helper.level - 1].x,1):
			var newTiles = tiles.instantiate()
			newTiles.position.x = x * 2.7
			newTiles.position.z = z * 2.7
			
			add_child(newTiles)
			allTiles.append(newTiles)
	$layer/score.max_value = Helper.levConfig[Helper.level - 1].target


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Helper.gameStarted and !timerStarted):
		timerStarted = true
		$bot.start(Helper.levConfig[Helper.level - 1].bot)
		

func _on_bot_timeout() -> void:
	
	var randomValue = randi_range(0,allTiles.size()-1)
	var randomTiles = allTiles[randomValue]
	pending.append(randomTiles)
	randomTiles.get_node("tile").set_surface_override_material(0,resource)
