extends StaticBody3D

var status = false
var detected = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(status and $tile.transparency !=0):
		$tile.transparency = move_toward($tile.transparency,1,0.01)
	elif(status and $tile.transparency == 0):
		status = false
		queue_free()
		

func _on_area_3d_body_entered(body: Node3D) -> void:
	if(!detected and body is CharacterBody3D):
		print(status)
		status = true
		detected = true
		var material = StandardMaterial3D.new()
		material.albedo_color = Color.RED
		$tile.material_override = material
		
