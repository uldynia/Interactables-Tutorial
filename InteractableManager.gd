class_name InteractableManager extends Node
static var instance
func _ready() -> void:
	if(instance == null):
		instance = self
	else:
		printerr("InteractableManager already exists!")

@export var _p_button : PackedScene
var buttons : Dictionary[Interactable, Button]
func AddButton(_interactable : Interactable):
	var button : Button = _p_button.instantiate()
	button.text = _interactable.display_name
	button.pressed.connect(_interactable._on_pressed)
	button.icon = _interactable.icon
	buttons.get_or_add(_interactable, button)
	add_child(button)

func RemoveButton(_interactable : Interactable):
	var button = buttons.get(_interactable)
	if(button != null):
		buttons.erase(button)
		button.queue_free()
