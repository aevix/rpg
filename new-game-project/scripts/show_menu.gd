extends CanvasLayer

func _process(delta: float) -> void:
	if Input.is_action_just_pressed('menu'):
		print('button pressed!')
		if $"../Menu".visible == false:
			$"../Menu".visible = true
		else:
			$"../Menu".visible = false


func _on_button_pressed() -> void:
	if $"../Menu".visible == false:
		$"../Menu".visible = true
	else:
		$"../Menu".visible = false
