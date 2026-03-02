class_name Interactable extends Area2D

@export var display_name : String
var callback : Callable
@export var icon : Texture

func _ready() -> void:
	body_entered.connect(_entered)
	body_exited.connect(_exited)
	
func _entered(body: Node2D):
	InteractableManager.instance.AddButton(self)

func _exited(body: Node2D):
	InteractableManager.instance.RemoveButton(self)

func _on_pressed():
	callback.call()
