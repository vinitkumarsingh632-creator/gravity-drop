extends StaticBody3D

var status = false
var gameStarted = Helper.gameStarted
@onready var material = preload("res://red.tres")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pass
	if(status and $tile.transparency == 1):
		status = false
		$tile.call_deferred("set_surface_override_material", 0, material)
		call_deferred("queue_free")
	elif(status ):
		$tile.transparency = move_toward($tile.transparency,1,0.006)
		print($tile.transparency)
		

func _on_area_3d_body_entered(body: Node3D) -> void:
	if(Helper.gameStarted and body is CharacterBody3D):
		
		status = true
		$tile.material_override = material
		
		
		
		
