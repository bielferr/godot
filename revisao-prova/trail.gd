extends Node2D

@onready var rect = $ColorRect

func _ready() -> void:
	$ColorRect.modulate.a = 0.5

	var tween = create_tween()
	tween.tween_property(rect, "modulate:a", 0.0, 1.0)

	await get_tree().create_timer(1.0).timeout
	queue_free()
