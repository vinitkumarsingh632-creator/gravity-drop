extends StaticBody3D

var transparencyStart = false
var gameStarted = Helper.gameStarted
@onready var material = preload("res://red.tres")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:

		
	if (transparencyStart or $"../".pending.has(self)) and $tile.transparency == 1:
		transparencyStart = false
		
		$"../".allTiles.erase(self)
		$"../".pending.erase(self)
		
		queue_free()
	elif(transparencyStart or $"../".pending.has(self)):
		$tile.transparency = move_toward($tile.transparency,1,0.006)
	
		

func _on_area_3d_body_entered(body: Node3D) -> void:
	
	if(Helper.gameStarted and !$"../".pending.has(self)):
		if(Helper.gameStarted and body is CharacterBody3D):
			$"../layer/score".value += 1
			print($"../layer/score".value)
			#$"../layer/scoreText".value = (clampf($"../layer/score".value,0,Helper.levConfig[Helper.level - 1].target))
			$"../layer/scoreText".text = str(clampf($"../layer/score".value,0,Helper.levConfig[Helper.level - 1].target))
			transparencyStart = true
			$tile.call_deferred("set_surface_override_material", 0, material)
		
		
		
		
		
