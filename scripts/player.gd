extends CharacterBody2D


const SPEED = 300.0
const TILE = 32
const HOLD = 0.5
var i = 0
var hold_counter = 0
var held = false

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if Input.is_action_pressed("ui_accept"):
		if hold_counter >= HOLD and not held:
			held = true
			rotate(-PI/2)
		hold_counter+= delta
	elif Input.is_action_just_released("ui_accept"):
		if hold_counter >= HOLD:
			if i == 3:
				i = 0
			else:
				i += 1
			hold_counter = 0
			held = false
		else:
			if i == 0:
				position.x += TILE
			elif i == 1:
				position.y -= TILE
			elif i == 2:
				position.x -= TILE
			else:
				position.y += TILE 

	move_and_slide()
