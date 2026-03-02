class_name InteractableManager extends Node
static var instance
func _ready() -> void:
	if(instance == null):
		instance = self
	else:
		printerr("InteractableManager already exists!")

@export var _p_button : PackedScene
func AddButton(_interactable : Interactable):
	pass
func RemoveButton(_interactable : Interactable):
	pass
