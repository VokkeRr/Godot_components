class_name ButtonEffectsModule
extends Node

@export var ease_type : Tween.EaseType
@export var transition_type : Tween.TransitionType
@export var anim_duration : float = 0.07
@export var scale : Vector2 = Vector2.ONE
@export var rotation : float = 3 

@onready var source_button: Button = get_parent()

var tween: Tween 

func _ready() -> void:
	source_button.mouse_entered.connect(_on_mouse_hovered.bind(true))
	source_button.mouse_exited.connect(_on_mouse_hovered.bind(false))
	source_button.pivot_offset_ratio = Vector2(0.5, 0.5)
	
func _on_mouse_hovered(hovered:bool) -> void:
	reset_tween()
	tween.tween_property(source_button,"scale", scale if hovered else Vector2.ONE,anim_duration)
	tween.tween_property(source_button,"rotation", rotation * [-1,1].pick_random() if hovered else 0.0 ,anim_duration)

func reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_ease(ease_type).set_trans(transition_type).set_parallel(true)
	
