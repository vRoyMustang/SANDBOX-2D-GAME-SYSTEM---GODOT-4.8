class_name PlayerSprite
extends AnimatedSprite2D

func play_anim(anim_name: StringName) -> void:
	if !sprite_frames.has_animation(anim_name):
		push_error("%s NO SE HA ENCONTRADO LA ANIMACION:" %anim_name)
		return
	
	play(anim_name)
