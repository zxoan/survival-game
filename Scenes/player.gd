extends CharacterBody2D

var speed = 200
var nearby_weapon: Area2D = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	move_and_slide()
	print(nearby_weapon)

	



func _on_pickup_area_area_entered(on_weapon) -> void:
	print("Area detected:", on_weapon.name)
	nearby_weapon = on_weapon
	
func _on_pickup_area_area_exited(off_weapon) -> void:
	print("Area left:", off_weapon.name)
	nearby_weapon = null
