extends Control

const MAIN_FONT := preload("res://assets/fonts/main.OTF")
const BACKGROUND_TEXTURE := preload("res://assets/images/存档读档.png")
const SLOT_PAGE_TEXTURE := preload("res://assets/icons/读档存档小页面.png")
const BACK_TEXTURE := preload("res://assets/icons/back_lobby.png")
const DESIGN_SIZE := Vector2(2532, 1170)
const BACK_RECT := Rect2(138, 78, 110, 90)
const SLOT_PAGE_RECT := Rect2(300, 270, 1904, 730)
const SLOT_RECTS: Array[Rect2] = [
	Rect2(306, 270, 535, 260),
	Rect2(904, 270, 535, 260),
	Rect2(1502, 270, 535, 260),
	Rect2(2100, 270, 535, 260),
	Rect2(306, 666, 535, 260),
	Rect2(904, 666, 535, 260),
	Rect2(1502, 666, 535, 260),
	Rect2(2100, 666, 535, 260),
]


func _ready() -> void:
	_build_layout()


func _build_layout() -> void:
	var background := TextureRect.new()
	background.texture = BACKGROUND_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	add_child(_make_design_texture_button(BACK_TEXTURE, BACK_RECT, Callable(SceneRouter, "return_from_save_load")))

	var slot_page := TextureRect.new()
	slot_page.texture = SLOT_PAGE_TEXTURE
	slot_page.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	slot_page.stretch_mode = TextureRect.STRETCH_SCALE
	slot_page.position = _design_to_viewport(SLOT_PAGE_RECT.position)
	slot_page.size = _design_size_to_viewport(SLOT_PAGE_RECT.size)
	slot_page.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(slot_page)

	for index in range(SLOT_RECTS.size()):
		_add_slot(index)


func _add_slot(index: int) -> void:
	var rect: Rect2 = SLOT_RECTS[index]
	var button := Button.new()
	button.flat = true
	button.focus_mode = Control.FOCUS_NONE
	button.position = _design_to_viewport(rect.position)
	button.size = _design_size_to_viewport(rect.size)
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.pressed.connect(func():
		UiFactory.play_click(button)
		_handle_slot(index)
	)
	add_child(button)

	var date_label := _make_slot_label("xx月xx日", 28, HORIZONTAL_ALIGNMENT_LEFT)
	date_label.position = _design_to_viewport(rect.position + Vector2(64, 184))
	date_label.size = _design_size_to_viewport(Vector2(240, 40))
	add_child(date_label)

	var time_label := _make_slot_label("xx:xx", 28, HORIZONTAL_ALIGNMENT_RIGHT)
	time_label.position = _design_to_viewport(rect.position + Vector2(342, 184))
	time_label.size = _design_size_to_viewport(Vector2(154, 40))
	add_child(time_label)


func _handle_slot(index: int) -> void:
	if index == 0:
		var ok := SaveManager.save_game()
		UiFactory.show_message(self, "存档", "存档成功。" if ok else "存档失败。")
		return
	if SaveManager.load_game():
		UiFactory.show_message(self, "读档", "读档成功。")
		await get_tree().create_timer(0.35).timeout
		SceneRouter.return_from_save_load()
	else:
		UiFactory.show_message(self, "读档", "没有找到可用存档。")


func _make_slot_label(text: String, font_size: int, alignment: HorizontalAlignment) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = alignment
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label


func _make_design_texture_button(texture: Texture2D, design_rect: Rect2, callback: Callable) -> TextureButton:
	var button := TextureButton.new()
	button.texture_normal = texture
	button.texture_hover = texture
	button.texture_pressed = texture
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.position = _design_to_viewport(design_rect.position)
	button.size = _design_size_to_viewport(design_rect.size)
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.pressed.connect(func():
		UiFactory.play_click(button)
		callback.call()
	)
	return button


func _design_to_viewport(position: Vector2) -> Vector2:
	return position * _get_viewport_scale()


func _design_size_to_viewport(size: Vector2) -> Vector2:
	return size * _get_viewport_scale()


func _get_viewport_scale() -> Vector2:
	var viewport_size := get_viewport_rect().size
	return Vector2(viewport_size.x / DESIGN_SIZE.x, viewport_size.y / DESIGN_SIZE.y)
