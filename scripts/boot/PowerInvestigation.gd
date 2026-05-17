extends RefCounted

const POWER_STOP_TEXTURE := preload("res://assets/images/tingdian.png")
const ELECTRIC_TEXTURE := preload("res://assets/images/electric.png")
const COMPUTE_TEXTURE := preload("res://assets/images/compute.png")
const CODE_TEXTURE := preload("res://assets/images/code.png")
const LOST_TEXTURE := preload("res://assets/images/lost.png")
const INTERACT_TEXTURE := preload("res://assets/icons/interact.png")
const INTERACT_ACTIVE_TEXTURE := preload("res://assets/icons/interact1.png")
const ROBOT_MECHANISM_INFO := "智能送药机器人机制：系统可能对内部人员（如医生）过度信任，允许他们在本地模式下修改关键治疗参数，且修改记录在断网期间无法同步至云端，或事后容易被伪造、覆盖。"
const COMPUTER_PASSWORD := "160920"
const CODE_DISCOVERY_TEXT := "线索：周明宇会编写机器人程序"
const PASSWORD_BOX_ORIGIN := Vector2(1360, 469)
const PASSWORD_BOX_SIZE := Vector2(74, 79)
const PASSWORD_BOX_GAP := 14.5
const LOST_DISCOVERY_TEXT := "线索：他的电脑上恰好显示案发当天仓库监控丢失"
const CODE_NEXT_PAGE_RECT := Rect2(1985, 740, 195, 105)

var scene_root: Control
var panel_layer: CanvasLayer
var main_font: Font
var build_right_menu_callback: Callable
var get_design_scale_callback: Callable
var play_click_callback: Callable
var play_panel_open_callback: Callable
var play_baoan_video_callback: Callable
var play_ostwo_frames_callback: Callable
var password_digits: Array[Label] = []
var password_value := ""
var compute_input_area: Control


func show_power_stop_scene(
		root: Control,
		layer: CanvasLayer,
		font: Font,
		build_right_menu: Callable,
		get_design_scale: Callable,
		play_click: Callable,
		play_panel_open: Callable,
		play_baoan_video: Callable
) -> void:
	scene_root = root
	panel_layer = layer
	main_font = font
	build_right_menu_callback = build_right_menu
	get_design_scale_callback = get_design_scale
	play_click_callback = play_click
	play_panel_open_callback = play_panel_open
	play_baoan_video_callback = play_baoan_video

	var background := TextureRect.new()
	background.texture = POWER_STOP_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(background)

	build_right_menu_callback.call()
	_build_power_interact_button()


func _build_power_interact_button() -> void:
	var button := TextureButton.new()
	button.texture_normal = INTERACT_TEXTURE
	button.texture_hover = INTERACT_TEXTURE
	button.texture_pressed = INTERACT_ACTIVE_TEXTURE
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	button.offset_left = -493
	button.offset_top = -352
	button.offset_right = -150
	button.offset_bottom = -55
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.pressed.connect(_show_electric_scene)
	scene_root.add_child(button)


func _show_electric_scene() -> void:
	play_click_callback.call()
	if scene_root != null and is_instance_valid(scene_root):
		for child in scene_root.get_children():
			child.queue_free()

	var background := TextureRect.new()
	background.texture = ELECTRIC_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(background)

	var click_area := Control.new()
	click_area.set_anchors_preset(Control.PRESET_FULL_RECT)
	click_area.mouse_filter = Control.MOUSE_FILTER_STOP
	click_area.gui_input.connect(_on_electric_scene_input)
	scene_root.add_child(click_area)
	build_right_menu_callback.call()


func _on_electric_scene_input(event: InputEvent) -> void:
	if not (event is InputEventMouseButton):
		return
	var mouse_event := event as InputEventMouseButton
	if mouse_event.button_index != MOUSE_BUTTON_LEFT or not mouse_event.pressed:
		return

	var design_scale: Vector2 = get_design_scale_callback.call()
	var design_position := mouse_event.position / design_scale
	if Rect2(910, 415, 430, 340).has_point(design_position):
		_show_robot_mechanism_popup()
	elif Rect2(1470, 240, 660, 580).has_point(design_position):
		play_baoan_video_callback.call()


func _show_robot_mechanism_popup() -> void:
	play_panel_open_callback.call()
	if panel_layer == null or not is_instance_valid(panel_layer):
		return
	for child in panel_layer.get_children():
		child.queue_free()

	var blocker := Control.new()
	blocker.set_anchors_preset(Control.PRESET_FULL_RECT)
	blocker.mouse_filter = Control.MOUSE_FILTER_STOP
	blocker.gui_input.connect(func(event: InputEvent):
		if event is InputEventMouseButton and (event as InputEventMouseButton).pressed:
			play_click_callback.call()
			blocker.queue_free()
	)
	panel_layer.add_child(blocker)

	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.45)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	blocker.add_child(shade)

	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -640
	panel.offset_top = -230
	panel.offset_right = 640
	panel.offset_bottom = 230
	blocker.add_child(panel)

	var label := Label.new()
	label.text = ROBOT_MECHANISM_INFO
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_override("font", main_font)
	label.add_theme_font_size_override("font_size", 36)
	label.custom_minimum_size = Vector2(1280, 460)
	panel.add_child(label)


func show_compute_login_scene(
		root: Control,
		layer: CanvasLayer,
		font: Font,
		get_design_scale: Callable,
		play_click: Callable,
		play_ostwo_frames: Callable
) -> void:
	scene_root = root
	panel_layer = layer
	main_font = font
	get_design_scale_callback = get_design_scale
	play_click_callback = play_click
	play_ostwo_frames_callback = play_ostwo_frames
	password_value = ""
	password_digits.clear()

	var background := TextureRect.new()
	background.texture = COMPUTE_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(background)

	var input_area := Control.new()
	compute_input_area = input_area
	input_area.set_anchors_preset(Control.PRESET_FULL_RECT)
	input_area.mouse_filter = Control.MOUSE_FILTER_STOP
	input_area.focus_mode = Control.FOCUS_ALL
	input_area.gui_input.connect(_on_compute_input)
	scene_root.add_child(input_area)
	input_area.grab_focus()

	for index in COMPUTER_PASSWORD.length():
		var label := Label.new()
		label.text = ""
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.add_theme_font_override("font", main_font)
		label.add_theme_font_size_override("font_size", 42)
		label.add_theme_color_override("font_color", Color(0.08, 0.09, 0.1, 1.0))
		label.position = _design_to_viewport(PASSWORD_BOX_ORIGIN + Vector2((PASSWORD_BOX_SIZE.x + PASSWORD_BOX_GAP) * index, 0.0))
		label.size = _design_size_to_viewport(PASSWORD_BOX_SIZE)
		input_area.add_child(label)
		password_digits.append(label)


func _on_compute_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and (event as InputEventMouseButton).pressed:
		if compute_input_area != null and is_instance_valid(compute_input_area):
			compute_input_area.grab_focus()
		return

	if not (event is InputEventKey):
		return
	var key_event := event as InputEventKey
	if not key_event.pressed or key_event.echo:
		return

	if key_event.keycode == KEY_BACKSPACE:
		if not password_value.is_empty():
			password_value = password_value.substr(0, password_value.length() - 1)
			_update_password_digits()
		return

	var character := char(key_event.unicode)
	if not character.is_valid_int() or password_value.length() >= COMPUTER_PASSWORD.length():
		return

	password_value += character
	_update_password_digits()
	if password_value == COMPUTER_PASSWORD:
		_show_code_scene()
	elif password_value.length() >= COMPUTER_PASSWORD.length():
		password_value = ""
		_update_password_digits()


func _update_password_digits() -> void:
	for index in password_digits.size():
		password_digits[index].text = password_value.substr(index, 1) if index < password_value.length() else ""


func _show_code_scene() -> void:
	play_click_callback.call()
	for child in scene_root.get_children():
		child.queue_free()

	var background := TextureRect.new()
	background.texture = CODE_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(background)

	var hint := Label.new()
	hint.text = CODE_DISCOVERY_TEXT
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hint.add_theme_font_override("font", main_font)
	hint.add_theme_font_size_override("font_size", 34)
	hint.add_theme_color_override("font_color", Color.WHITE)
	hint.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.75))
	hint.add_theme_constant_override("shadow_offset_x", 2)
	hint.add_theme_constant_override("shadow_offset_y", 2)
	hint.anchor_left = 0.0
	hint.anchor_right = 1.0
	hint.anchor_top = 1.0
	hint.anchor_bottom = 1.0
	hint.offset_left = 0
	hint.offset_right = 0
	hint.offset_top = -96
	hint.offset_bottom = -34
	scene_root.add_child(hint)

	var click_area := Control.new()
	click_area.set_anchors_preset(Control.PRESET_FULL_RECT)
	click_area.mouse_filter = Control.MOUSE_FILTER_STOP
	click_area.gui_input.connect(_on_code_scene_input)
	scene_root.add_child(click_area)


func _on_code_scene_input(event: InputEvent) -> void:
	if not (event is InputEventMouseButton):
		return
	var mouse_event := event as InputEventMouseButton
	if mouse_event.button_index != MOUSE_BUTTON_LEFT or not mouse_event.pressed:
		return

	var design_position := mouse_event.position / (get_design_scale_callback.call() as Vector2)
	if CODE_NEXT_PAGE_RECT.has_point(design_position):
		_show_lost_scene()


func _show_lost_scene() -> void:
	play_click_callback.call()
	for child in scene_root.get_children():
		child.queue_free()

	var background := TextureRect.new()
	background.texture = LOST_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(background)

	_add_bottom_hint(LOST_DISCOVERY_TEXT)

	var timer := scene_root.get_tree().create_timer(1.0)
	timer.timeout.connect(func():
		if play_ostwo_frames_callback.is_valid():
			play_ostwo_frames_callback.call()
	)


func _add_bottom_hint(text: String) -> void:
	var hint := Label.new()
	hint.text = text
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hint.add_theme_font_override("font", main_font)
	hint.add_theme_font_size_override("font_size", 34)
	hint.add_theme_color_override("font_color", Color.WHITE)
	hint.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.75))
	hint.add_theme_constant_override("shadow_offset_x", 2)
	hint.add_theme_constant_override("shadow_offset_y", 2)
	hint.anchor_left = 0.0
	hint.anchor_right = 1.0
	hint.anchor_top = 1.0
	hint.anchor_bottom = 1.0
	hint.offset_left = 0
	hint.offset_right = 0
	hint.offset_top = -96
	hint.offset_bottom = -34
	scene_root.add_child(hint)


func _design_to_viewport(position: Vector2) -> Vector2:
	return position * (get_design_scale_callback.call() as Vector2)


func _design_size_to_viewport(size: Vector2) -> Vector2:
	return size * (get_design_scale_callback.call() as Vector2)
