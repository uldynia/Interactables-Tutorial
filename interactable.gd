extends Area2D

func _ready() -> void:
	body_entered.connect(_entered)
	body_exited.connect(_exited)
	
func _entered(body: Node2D):
	print("Hello!")

func _exited(body: Node2D):
	print("Goodbye!")
