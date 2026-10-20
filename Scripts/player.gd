extends CharacterBody2D

var hitscan = preload("res://Scripts/hitscan_weapons.gd").new()

var speed = 200
var nearby_weapon: Area2D = null
var inventory = [null, null, null]
var selected_slot = 0
var weapon_equipped = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	_look_at_mouse()
	
	if Input.is_action_just_pressed("shoot"):
		if weapon_equipped:
			var weapon_name = inventory[selected_slot]
			hitscan.shoot(self, get_global_mouse_position(), weapon_name)
	
	if Input.is_action_just_pressed("drop_item"):
		drop_weapon()
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	move_and_slide()
			
	if nearby_weapon != null and Input.is_action_just_pressed("pick_up"):
		var stored = false
		for i in range(inventory.size()):
			if inventory[i] == null:
				inventory[i] = nearby_weapon.name
				print("Picked up: ", nearby_weapon.name)
				stored = true
				break

		if stored:
			nearby_weapon.queue_free()
			nearby_weapon = null
		else:
			print("Inventory is full!")
		
	if Input.is_action_just_pressed("weapon_1"):
		selected_slot = 0
	elif Input.is_action_just_pressed("weapon_2"):
		selected_slot = 1
	elif Input.is_action_just_pressed("weapon_3"):
		selected_slot = 2
	
	
	if Input.is_action_just_pressed("weapon_1") or Input.is_action_just_pressed("weapon_2") or Input.is_action_just_pressed("weapon_3"):
		if inventory[selected_slot] != null:
			var weapon_name = inventory[selected_slot]
			$WeaponSprite.texture = get_weapon_texture(weapon_name)
			$WeaponSprite.scale = get_weapon_scale(weapon_name)
			weapon_equipped = true
		else:
			$WeaponSprite.texture = null
			weapon_equipped = false


func _on_pickup_area_area_entered(on_weapon) -> void:
	#print("Area detected:", on_weapon.name)
	nearby_weapon = on_weapon
	
func _on_pickup_area_area_exited(off_weapon) -> void:
	#print("Area left:", off_weapon.name)
	nearby_weapon = null
	

func get_weapon_texture(weapon_name: String) -> Texture2D:
	match weapon_name:
		"m1911":
			return preload("res://Assets/Weapons/m1911_placeholder.png")
		"knife":
			return preload("res://Assets/Weapons/knife_placeholder.png")
		"machete":
			return preload("res://Assets/Weapons/machete_placeholder.png")
		"m4":
			return preload("res://Assets/Weapons/m4_placeholder.png")
		"crossbow":
			return preload("res://Assets/Weapons/crossbow_placeholder.png")
	return null
	
	

func get_weapon_scale(weapon_name: String) -> Vector2:
	var weapon_scene: PackedScene = null

	match weapon_name:
		"m1911":
			weapon_scene = preload("res://Scenes/m1911.tscn")
		"knife":
			weapon_scene = preload("res://Scenes/knife.tscn")
		"machete":
			weapon_scene = preload("res://Scenes/machete.tscn")
		"m4":
			weapon_scene = preload("res://Scenes/m4.tscn")
		"crossbow":
			weapon_scene = preload("res://Scenes/crossbow.tscn")		

	if weapon_scene == null:
		return Vector2.ONE

	var weapon = weapon_scene.instantiate()
	var weapon_sprite = weapon.get_node("Sprite2D")
	var weapon_scale = weapon_sprite.scale
	weapon.free()

	return weapon_scale
	
	
func _look_at_mouse():
	var mouse_pos = get_global_mouse_position()
	$WeaponSprite.look_at(mouse_pos)
	$WeaponSprite.flip_v = mouse_pos.x < global_position.x
	

func drop_weapon():
	if not weapon_equipped:
		return
	var weapon_name = inventory[selected_slot]

	# Don't do anything if the slot is empty.
	if weapon_name == null:
		return

	var weapon_scene: PackedScene = null

	match weapon_name:
		"m1911":
			weapon_scene = preload("res://Scenes/m1911.tscn")
		"knife":
			weapon_scene = preload("res://Scenes/knife.tscn")
		"machete":
			weapon_scene = preload("res://Scenes/machete.tscn")
		"m4":
			weapon_scene = preload("res://Scenes/m4.tscn")
		"crossbow":
			weapon_scene = preload("res://Scenes/crossbow.tscn")

	if weapon_scene == null:
		return

	var dropped_weapon = weapon_scene.instantiate()
	get_parent().add_child(dropped_weapon)

	# Drop it slightly in front of the player.
	dropped_weapon.global_position = global_position + Vector2(10, 0)

	# Empty the inventory slot.
	inventory[selected_slot] = null

	# Hide the equipped weapon.
	$WeaponSprite.texture = null
	
