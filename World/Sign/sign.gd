extends StaticBody2D

@export_multiline var sign_text: String = ""

@onready var interactable: Interactable = %Interactable

func _ready() -> void:
	interactable.interacted.connect(_on_interacted)

func _on_interacted(_interaction_player: Player) -> void:
	print(sign_text)
