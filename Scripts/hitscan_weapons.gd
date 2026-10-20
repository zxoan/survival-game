extends Node

	

func shoot(
	shooter: Node2D,
	target_position: Vector2,
	weapon_name: String
	) -> void:
	var stats = WeaponsDatabase.WEAPONS.get(weapon_name)

	if stats == null:
		print("No stats found for: ", weapon_name)
		return

	print("Shooting with: ", weapon_name)
	print("Damage: ", stats["damage"])
	print("Range: ", stats["range"])

	var origin = shooter.global_position
	var direction = (target_position - origin).normalized()
	var end_position = origin + direction * stats["range"]

	var query = PhysicsRayQueryParameters2D.create(
		origin,
		end_position
	)

	query.exclude = [shooter.get_rid()]

	var result = shooter.get_world_2d().direct_space_state.intersect_ray(query)

	if result.is_empty():
		return

	var target = result["collider"]

	if target.has_method("take_damage"):
		target.take_damage(stats["damage"])
