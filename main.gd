extends Node3D

@onready var tiles = preload("res://tiles.tscn")
var allTiles = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	for z in range(-10,10,1):
		for x in range(-10,10,1):
			var newTiles = tiles.instantiate()
			newTiles.position.x = x * 1.7
			newTiles.position.z = z * 1.7
			add_child(newTiles)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
