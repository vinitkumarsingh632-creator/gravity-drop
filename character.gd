extends CharacterBody3D

func _ready() -> void:
	$"../".tiles_prepared.connect(_position_character)
	
func  _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * 0.003)
		
		
func _physics_process(delta: float) -> void:
	if(position.y < -10):
		position.y  = -10
		Helper.gameEnded = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		$"../layer/level".text = 'Game Over'
		$"../layer/level".visible = true
		if(int($"../layer/scoreText".text) == Helper.levConfig[Helper.level - 1].target):
			$"../layer/desc".text = Helper.levConfig[Helper.level - 1].win
			
		else:
			$"../layer/desc".text = Helper.levConfig[Helper.level - 1].lose
		$"../layer/desc".visible = true
		if(Helper.level == 3):
			$"../layer/next".visible = false
			$"../layer/next".disabled = true
		else:
			$"../layer/next".visible = true
		$"../layer/retry".visible = true
	if(Input.is_action_just_pressed("ui_cancel")):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
	if (Input.is_action_just_pressed("jump")):
		if(is_on_floor()):
			velocity.y = 6
			
	if Input.is_action_pressed("forward") and $"../".dialogClosed:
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
		pass
	if(not is_on_floor() and !Helper.gameEnded):
		
		velocity += get_gravity() * delta *1.2

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_released("forward"):
		velocity.x = 0
func _position_character ():
	var entropy = randi_range(0,$"../".allTiles.size()-1)
	position.x = $"../".allTiles[entropy].position.x
	position.z = $"../".allTiles[entropy].position.z
