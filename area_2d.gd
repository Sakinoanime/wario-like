extends Area2D

@onready var sprite: Sprite2D = $Sprite2D

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		# Get the click coordinates relative to the sprite's center
		var local_pos = sprite.to_local(get_global_mouse_position())
		
		# Get image dimensions and convert local position to image coordinates
		var texture = sprite.texture
		var tex_size = texture.get_size()
		var pixel_pos = local_pos + (tex_size / 2.0)
		
		# Check bounds before sampling pixel data
		if Rect2(Vector2.ZERO, tex_size).has_point(pixel_pos):
			var img = texture.get_image()
			var alpha = img.get_pixelv(Vector2i(pixel_pos)).a
			
			if alpha > 0.1: # Threshold (0 = fully transparent, 1 = solid)
				print("Clicked directly on the visible part of the PNG!")
