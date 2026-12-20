class_name PlayerSprite
extends AnimatedSprite2D

func play_anim(anim: StringName) -> void:
	if !anim:
		push_error("VERIFICAR QUE SEA LA ANIMACION CORRECTA")
		return
	
	play(anim)
