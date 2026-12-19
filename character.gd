extends CharacterBody3D

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func  _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * 0.003)
		
		
func _physics_process(delta: float) -> void:
	
	if(Input.is_action_just_pressed("ui_cancel")):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if (Input.is_action_just_pressed("ui_down")):
		if(is_on_floor()):
			velocity.y = 20
	if Input.is_action_pressed("ui_up"):
		print(is_on_floor())
		Helper.gameStarted = true
		$"Casual_2/AnimationPlayer".play('Run')
		var forward = transform.basis.z.normalized()
		
		velocity.x = forward.x * 5
		velocity.z = forward.z * 5
	else:
		$Casual_2/AnimationPlayer.play("Idle")
		velocity.x = 0
		velocity.z = 0
	move_and_slide()
	if(position.y < -50):
		print('doofer')
	if(not is_on_floor()):
		
		velocity += get_gravity() * delta * 5.0

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_released("ui_up"):
		velocity.x = 0
