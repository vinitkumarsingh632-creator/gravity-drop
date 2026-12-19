extends StaticBody3D

var status = false
var gameStarted = Helper.gameStarted
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pass
	if(status and $tile.transparency == 1):
		status = false
		print("runnng")
		queue_free()
	elif(status ):
		$tile.transparency = move_toward($tile.transparency,1,0.006)
		print($tile.transparency)
		

func _on_area_3d_body_entered(body: Node3D) -> void:
	if(Helper.gameStarted and body is CharacterBody3D):
		
		status = true
		
		var material = StandardMaterial3D.new()
		material.albedo_color = Color.RED
		$tile.material_override = material
		
