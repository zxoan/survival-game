extends CharacterBody2D


var health: float = 100.0
var is_dying: bool = false

func take_damage(amount: float) -> void:
	if is_dying:
		return

	health -= amount
	print("Target took ", amount, " damage!")
	print("Remaining health: ", health)

	if health <= 0:
		die()

func die() -> void:
	is_dying = true
	print("Target destroyed!")

	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 1.0)
	tween.tween_callback(queue_free)
