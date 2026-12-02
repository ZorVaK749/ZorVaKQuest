extends SceneTree

# Capturas reproducibles para revision visual. Requiere render real, no headless.
# godot --path . --script res://tests/beta_capture.gd -- --output=C:/ruta/capturas
func _initialize() -> void:
	call_deferred("run")

func run() -> void:
	var destination := "user://beta_captures"
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--output="):
			destination = argument.trim_prefix("--output=")
	DirAccess.make_dir_recursive_absolute(destination)
	root.size = Vector2i(1152, 768)
	var level = load("res://beta/nivel_1.tscn").instantiate()
	root.add_child(level)
	current_scene = level
	for id in ["arrival", "hall", "boxes", "hall2"]:
		if id != "arrival":
			var spawn := Vector2(0, -400) if id == "hall" else Vector2(384, 0) if id == "boxes" else Vector2(0, 168)
			level.request_room(id, spawn)
		await create_timer(0.25).timeout
		for enemy in level.room.enemies:
			enemy.set_physics_process(false)
		await RenderingServer.frame_post_draw
		var path := destination.path_join(id + ".png")
		var error := root.get_texture().get_image().save_png(path)
		if error != OK:
			push_error("No se pudo guardar: " + path)
			quit(1)
			return
		print("CAPTURE: ", ProjectSettings.globalize_path(path))
	quit()
