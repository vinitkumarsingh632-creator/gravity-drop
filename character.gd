extends CharacterBody3D

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func  _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		$camera.rotate_y(-event.relative.x * 0.003)
		
		
func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("ui_cancel")):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
