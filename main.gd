extends Node3D
signal  tiles_prepared
@onready var tiles = preload("res://tiles.tscn")
@onready var resource = preload("res://blue.tres")
var pending = []
var allTiles = []
var dialogClosed = false
var timerStarted = false
# Called when the node enters the scene tree for the first time.
func _entropy():
	return randi_range(0,1)
func _ready() -> void:
	
	$layer/level.text = Helper.levConfig[Helper.level -1].level
	$layer/desc.text = Helper.levConfig[Helper.level - 1].desc
	for z in range(-1 * (Helper.levConfig[Helper.level - 1].z),Helper.levConfig[Helper.level - 1].z,1):
		for x in range(-1 *( Helper.levConfig[Helper.level - 1].x),Helper.levConfig[Helper.level - 1].x,1):
			
			if(Helper.level == 2 and _entropy() == 0):
				continue
			var newTiles = tiles.instantiate()
			newTiles.position.x = x * 2.7
			newTiles.position.z = z * 2.7
			
			add_child(newTiles)
			allTiles.append(newTiles)
	$layer/score.max_value = Helper.levConfig[Helper.level - 1].target
	tiles_prepared.emit()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Helper.gameStarted and !timerStarted):
		timerStarted = true
		$bot.start(Helper.levConfig[Helper.level - 1].bot)
	
		

func _on_bot_timeout() -> void:
	
	if(allTiles.size() > 0):
		var randomValue = randi_range(0,allTiles.size()-1)
		var randomTiles = allTiles[randomValue]
		pending.append(randomTiles)
		randomTiles.get_node("tile").set_surface_override_material(0,resource)
	else:
		$bot.stop()


func _on_close_pressed() -> void:
	if(!Helper.gameEnded):
		$layer/level.visible = false
		$layer/desc.visible = false
		$layer/close.visible = false
		$layer/close.disabled = true
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		dialogClosed = true


func _on_retry_pressed() -> void:
	Helper.gameStarted = false
	Helper.gameEnded = false
	get_tree().reload_current_scene()


func _on_next_pressed() -> void:
	Helper.level+=1
	Helper.gameStarted = false
	Helper.gameEnded = false
	get_tree().reload_current_scene()
