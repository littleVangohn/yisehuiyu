extends Control

const FRAME_DIR := "res://assets/videos/hospital_exterior_frames"
const FRAME_RATE := 12.0
const EMPTY_LOT_TEXTURE := preload("res://assets/images/empty_lot.jpg")
const FRAGMENTS_TEXTURE := preload("res://assets/images/fragments.png")
const PUZZLE_TEXTURE := preload("res://assets/images/puzzle.png")
const MAIN_FONT := preload("res://assets/fonts/main.OTF")
const SETTING_TEXTURE := preload("res://assets/images/setting.png")
const SETTINGS_ICON_TEXTURE := preload("res://assets/icons/settings.png")
const BACK_LOBBY_ICON_TEXTURE := preload("res://assets/icons/back_lobby.png")
const BACK_LOBBY_TEXT_TEXTURE := preload("res://assets/icons/back_lobby1.png")
const SAVE_LOAD_TEXT_TEXTURE := preload("res://assets/icons/Save and Load.png")
const NPC_INQUIRY_TEXT_TEXTURE := preload("res://assets/icons/npc_archive1.png")
const SHOP_TEXT_TEXTURE := preload("res://assets/icons/shop.png")
const STORY_RECALL_TEXT_TEXTURE := preload("res://assets/icons/story_recall.png")
const FRAGMENT_TEXTURES: Array[Texture2D] = [
	preload("res://assets/images/fragment_1.png"),
	preload("res://assets/images/fragment_2.png"),
	preload("res://assets/images/fragment_3.png"),
	preload("res://assets/images/fragment_4.png"),
	preload("res://assets/images/fragment_5.png"),
]
const DESIGN_SIZE := Vector2(2532, 1170)
const FRAGMENT_LAYOUT_SIZE := Vector2(1433, 600)
const FRAGMENT_HITBOXES: Array[Rect2] = [
	Rect2(36, 494, 176, 106),
	Rect2(1072, 470, 166, 130),
	Rect2(1284, 308, 149, 100),
	Rect2(0, 172, 102, 78),
	Rect2(618, 0, 98, 36),
]
const PUZZLE_REFERENCE_SIZE := Vector2(1254, 1254)
const PUZZLE_TARGET_RECTS: Array[Rect2] = [
	Rect2(630, 650, 560, 505),
	Rect2(105, 700, 405, 525),
	Rect2(760, 45, 435, 485),
	Rect2(385, 330, 485, 515),
	Rect2(80, 45, 455, 450),
]
const PUZZLE_SCATTER_RECTS: Array[Rect2] = [
	Rect2(1420, 175, 470, 425),
	Rect2(170, 655, 340, 440),
	Rect2(1510, 650, 365, 405),
	Rect2(720, 145, 405, 430),
	Rect2(220, 125, 380, 375),
]
const PUZZLE_SNAP_DISTANCE := 170.0
const PUZZLE_COMPLETION_TEXT := "这是女孩程诺的画，图中有小女孩程诺、爸爸吴峰、妈妈程晓、以及和妈妈关系很要好的医生哥哥周明宇。只是...自从吴峰坠楼后，关于这起案件外界众说纷纭，真相更是迷雾重重...此次你的前来不知是否能拨开重重迷雾，追寻真相踪影。"
const PUZZLE_TEXT_FADE_SECONDS := 3.6
const COMPLETED_PUZZLE_MAX_WIDTH_RATIO := 0.50
const COMPLETED_PUZZLE_MAX_HEIGHT_RATIO := 0.84
const SETTINGS_BUTTON_RECT := Rect2(2265, 74, 118, 118)
const SETTINGS_BACK_RECT := Rect2(138, 78, 110, 90)
const SETTINGS_MENU_ITEMS: Array[Dictionary] = [
	{
		"texture": BACK_LOBBY_TEXT_TEXTURE,
		"rect": Rect2(570, 202, 367, 159),
		"callback": "go_lobby",
	},
	{
		"texture": NPC_INQUIRY_TEXT_TEXTURE,
		"rect": Rect2(1408, 288, 263, 159),
		"panel_title": "NPC档案",
		"panel_type": "NpcArchivePanel",
	},
	{
		"texture": SAVE_LOAD_TEXT_TEXTURE,
		"rect": Rect2(825, 750, 275, 155),
		"callback": "go_save_load",
	},
	{
		"texture": SHOP_TEXT_TEXTURE,
		"rect": Rect2(1368, 928, 292, 160),
		"panel_title": "商城",
		"panel_type": "ShopPanel",
	},
	{
		"texture": STORY_RECALL_TEXT_TEXTURE,
		"rect": Rect2(1990, 635, 367, 159),
		"panel_title": "故事回溯",
		"panel_type": "StoryRecallPanel",
	},
]

var frames: Array[Texture2D] = []
var frame_index := 0
var elapsed := 0.0
var intro_playing := true
var image_view: TextureRect
var fragments_view: TextureRect
var enlarged_layer: Control
var puzzle_layer: Control
var fragment_hotspots: Array[Button] = []
var collected_fragments: Array[bool] = []
var pending_fragment_index := -1
var pending_fragment_position := Vector2.ZERO
var pending_fragment_size := Vector2.ZERO
var puzzle_pieces: Array[TextureRect] = []
var puzzle_targets: Array[Rect2] = []
var dragging_piece: TextureRect
var drag_offset := Vector2.ZERO
var puzzle_completed := false
var completed_puzzle_view: TextureRect
var completed_story_label: Label
var hud_layer: CanvasLayer
var settings_layer: CanvasLayer


func _ready() -> void:
	SceneRouter.play_dungeon_bgm()
	collected_fragments.resize(FRAGMENT_TEXTURES.size())
	collected_fragments.fill(false)
	_build_layout()
	if SceneRouter.should_resume_dungeon_intro_empty_lot():
		_show_empty_lot()
		return
	_load_frames()
	if frames.is_empty():
		_show_empty_lot()
		return
	image_view.texture = frames[0]


func _process(delta: float) -> void:
	if not intro_playing or frames.is_empty():
		return
	elapsed += delta
	var next_index: int = int(elapsed * FRAME_RATE)
	if next_index >= frames.size():
		_show_empty_lot()
		return
	if next_index != frame_index:
		frame_index = next_index
		image_view.texture = frames[frame_index]


func _unhandled_input(event: InputEvent) -> void:
	if intro_playing and (event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_cancel")):
		_show_empty_lot()
		return
	if _try_handle_fragment_click(event):
		return
	if puzzle_completed and completed_puzzle_view != null and is_instance_valid(completed_puzzle_view) and event is InputEventMouseButton:
		var puzzle_mouse_event := event as InputEventMouseButton
		if puzzle_mouse_event.button_index == MOUSE_BUTTON_LEFT and puzzle_mouse_event.pressed:
			SceneRouter.go_dungeon()
			return
	if enlarged_layer != null and is_instance_valid(enlarged_layer) and event is InputEventMouseButton:
		var mouse_event := event as InputEventMouseButton
		if mouse_event.button_index == MOUSE_BUTTON_LEFT and mouse_event.pressed:
			_close_enlarged_fragment()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event := event as InputEventMouseButton
		if mouse_event.button_index != MOUSE_BUTTON_LEFT:
			return
		if mouse_event.pressed:
			if _try_start_drag_at(mouse_event.position):
				get_viewport().set_input_as_handled()
		elif dragging_piece != null:
			_finish_drag_piece()
			get_viewport().set_input_as_handled()
	elif dragging_piece != null and event is InputEventMouseMotion:
		var motion_event := event as InputEventMouseMotion
		dragging_piece.global_position = motion_event.global_position - drag_offset
		get_viewport().set_input_as_handled()


func _build_layout() -> void:
	var background := ColorRect.new()
	background.color = Color.BLACK
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	image_view = TextureRect.new()
	image_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	image_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	image_view.set_anchors_preset(Control.PRESET_FULL_RECT)
	image_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(image_view)


func _load_frames() -> void:
	var dir := DirAccess.open(FRAME_DIR)
	if dir == null:
		return
	var file_names: PackedStringArray = dir.get_files()
	file_names.sort()
	for file_name in file_names:
		if not file_name.ends_with(".jpg"):
			continue
		var texture: Texture2D = load("%s/%s" % [FRAME_DIR, file_name]) as Texture2D
		if texture != null:
			frames.append(texture)


func _show_empty_lot() -> void:
	intro_playing = false
	set_process(false)
	frames.clear()
	image_view.texture = EMPTY_LOT_TEXTURE

	fragments_view = TextureRect.new()
	fragments_view.texture = FRAGMENTS_TEXTURE
	fragments_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	fragments_view.stretch_mode = TextureRect.STRETCH_SCALE
	fragments_view.set_anchors_preset(Control.PRESET_FULL_RECT)
	fragments_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(fragments_view)

	for index in range(FRAGMENT_HITBOXES.size()):
		var hotspot := _make_fragment_hotspot(index)
		fragment_hotspots.append(hotspot)
		add_child(hotspot)
	_build_hud()


func _make_fragment_hotspot(index: int) -> Button:
	var hit_rect := _get_fragment_hit_rect(index)
	var button := Button.new()
	button.text = ""
	button.flat = true
	button.focus_mode = Control.FOCUS_NONE
	button.position = hit_rect.position
	button.size = hit_rect.size
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.self_modulate = Color(1, 1, 1, 0)
	button.pressed.connect(func():
		UiFactory.play_click(button)
		_select_fragment(index, hit_rect.position, hit_rect.size)
	)
	return button


func _select_fragment(index: int, hit_position: Vector2, hit_size: Vector2) -> void:
	if collected_fragments[index] or pending_fragment_index != -1:
		return
	pending_fragment_index = index
	pending_fragment_position = hit_position
	pending_fragment_size = hit_size
	_show_enlarged_fragment(index)


func _hide_ground_fragment(hit_position: Vector2, hit_size: Vector2) -> void:
	if fragments_view == null:
		return
	var viewport_size := get_viewport_rect().size
	var source_position := Vector2i(
		int(hit_position.x / viewport_size.x * float(EMPTY_LOT_TEXTURE.get_width())),
		int(hit_position.y / viewport_size.y * float(EMPTY_LOT_TEXTURE.get_height()))
	)
	var source_size := Vector2i(
		int(hit_size.x / viewport_size.x * float(EMPTY_LOT_TEXTURE.get_width())),
		int(hit_size.y / viewport_size.y * float(EMPTY_LOT_TEXTURE.get_height()))
	)
	var patch_image: Image = EMPTY_LOT_TEXTURE.get_image().get_region(Rect2i(source_position, source_size))
	var patch := TextureRect.new()
	patch.texture = ImageTexture.create_from_image(patch_image)
	patch.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	patch.stretch_mode = TextureRect.STRETCH_SCALE
	patch.position = hit_position
	patch.size = hit_size
	patch.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(patch)


func _show_enlarged_fragment(index: int) -> void:
	if enlarged_layer != null and is_instance_valid(enlarged_layer):
		enlarged_layer.queue_free()

	enlarged_layer = Control.new()
	enlarged_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	enlarged_layer.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(enlarged_layer)

	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.62)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	shade.gui_input.connect(func(event: InputEvent):
		if event is InputEventMouseButton:
			var mouse_event := event as InputEventMouseButton
			if mouse_event.button_index == MOUSE_BUTTON_LEFT and mouse_event.pressed:
				_close_enlarged_fragment()
				shade.accept_event()
	)
	enlarged_layer.add_child(shade)

	var fragment := TextureRect.new()
	fragment.texture = FRAGMENT_TEXTURES[index]
	fragment.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	fragment.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	fragment.set_anchors_preset(Control.PRESET_CENTER)
	fragment.offset_left = -600
	fragment.offset_top = -520
	fragment.offset_right = 600
	fragment.offset_bottom = 520
	fragment.mouse_filter = Control.MOUSE_FILTER_IGNORE
	enlarged_layer.add_child(fragment)


func _close_enlarged_fragment() -> void:
	if pending_fragment_index < 0:
		return
	var index := pending_fragment_index
	pending_fragment_index = -1
	_hide_ground_fragment(pending_fragment_position, pending_fragment_size)
	collected_fragments[index] = true
	if index < fragment_hotspots.size() and fragment_hotspots[index] != null:
		fragment_hotspots[index].queue_free()
	if enlarged_layer != null and is_instance_valid(enlarged_layer):
		enlarged_layer.queue_free()
		enlarged_layer = null
	if _all_fragments_collected():
		_show_puzzle()


func _all_fragments_collected() -> bool:
	for collected in collected_fragments:
		if not collected:
			return false
	return true


func _show_puzzle() -> void:
	if puzzle_layer != null and is_instance_valid(puzzle_layer):
		return
	if fragments_view != null and is_instance_valid(fragments_view):
		fragments_view.queue_free()
	for hotspot in fragment_hotspots:
		if hotspot != null and is_instance_valid(hotspot):
			hotspot.queue_free()

	puzzle_layer = Control.new()
	puzzle_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	puzzle_layer.mouse_filter = Control.MOUSE_FILTER_PASS
	add_child(puzzle_layer)
	_build_puzzle_targets()

	var order := [4, 1, 3, 0, 2]
	for index in order:
		var piece := _make_puzzle_piece(index)
		puzzle_pieces.append(piece)
		puzzle_layer.add_child(piece)


func _try_handle_fragment_click(event: InputEvent) -> bool:
	if intro_playing:
		return false
	if puzzle_layer != null and is_instance_valid(puzzle_layer):
		return false
	if pending_fragment_index != -1:
		return false
	if enlarged_layer != null and is_instance_valid(enlarged_layer):
		return false
	if event is not InputEventMouseButton:
		return false
	var mouse_event := event as InputEventMouseButton
	if mouse_event.button_index != MOUSE_BUTTON_LEFT or not mouse_event.pressed:
		return false
	for index in range(FRAGMENT_HITBOXES.size()):
		if collected_fragments[index]:
			continue
		var hit_rect := _get_fragment_hit_rect(index)
		if hit_rect.has_point(mouse_event.position):
			_select_fragment(index, hit_rect.position, hit_rect.size)
			get_viewport().set_input_as_handled()
			return true
	return false


func _get_fragment_hit_rect(index: int) -> Rect2:
	var source_rect: Rect2 = FRAGMENT_HITBOXES[index]
	var viewport_size: Vector2 = get_viewport_rect().size
	var scale: Vector2 = Vector2(viewport_size.x / FRAGMENT_LAYOUT_SIZE.x, viewport_size.y / FRAGMENT_LAYOUT_SIZE.y)
	return Rect2(
		Vector2(source_rect.position.x * scale.x, source_rect.position.y * scale.y),
		Vector2(source_rect.size.x * scale.x, source_rect.size.y * scale.y)
	)


func _build_puzzle_targets() -> void:
	puzzle_targets.clear()
	var scale: float = _get_puzzle_scale()
	var origin: Vector2 = _get_puzzle_origin(scale)
	for rect in PUZZLE_TARGET_RECTS:
		puzzle_targets.append(Rect2(origin + rect.position * scale, rect.size * scale))


func _make_puzzle_piece(index: int) -> TextureRect:
	var target_rect: Rect2 = puzzle_targets[index]
	var scatter_rect: Rect2 = Rect2(PUZZLE_SCATTER_RECTS[index].position * _get_design_scale(), target_rect.size)
	var piece := TextureRect.new()
	piece.texture = FRAGMENT_TEXTURES[index]
	piece.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	piece.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	piece.position = scatter_rect.position
	piece.size = target_rect.size
	piece.mouse_filter = Control.MOUSE_FILTER_IGNORE
	piece.mouse_default_cursor_shape = Control.CURSOR_DRAG
	piece.set_meta("fragment_index", index)
	return piece


func _try_start_drag_at(mouse_position: Vector2) -> bool:
	if puzzle_layer == null or not is_instance_valid(puzzle_layer) or puzzle_completed:
		return false
	for i in range(puzzle_pieces.size() - 1, -1, -1):
		var piece := puzzle_pieces[i]
		if piece == null or not is_instance_valid(piece):
			continue
		var rect := Rect2(piece.global_position, piece.size)
		if rect.has_point(mouse_position):
			_start_drag_piece(piece, mouse_position)
			return true
	return false


func _start_drag_piece(piece: TextureRect, mouse_position: Vector2) -> void:
	if puzzle_completed:
		return
	dragging_piece = piece
	drag_offset = mouse_position - piece.global_position
	piece.move_to_front()
	piece.mouse_default_cursor_shape = Control.CURSOR_CAN_DROP


func _finish_drag_piece() -> void:
	if dragging_piece == null:
		return
	var piece := dragging_piece
	dragging_piece = null
	piece.mouse_default_cursor_shape = Control.CURSOR_DRAG
	_try_snap_piece(piece)
	_check_puzzle_completed()


func _try_snap_piece(piece: TextureRect) -> void:
	var index: int = int(piece.get_meta("fragment_index"))
	var target: Rect2 = puzzle_targets[index]
	if piece.position.distance_to(target.position) <= PUZZLE_SNAP_DISTANCE or piece.get_rect().intersects(target):
		piece.position = target.position


func _check_puzzle_completed() -> void:
	for piece in puzzle_pieces:
		var index: int = int(piece.get_meta("fragment_index"))
		var target: Rect2 = puzzle_targets[index]
		if piece.position.distance_to(target.position) > 1.0:
			return
	_finish_puzzle()


func _finish_puzzle() -> void:
	if completed_puzzle_view != null and is_instance_valid(completed_puzzle_view):
		return
	puzzle_completed = true
	for piece in puzzle_pieces:
		piece.mouse_filter = Control.MOUSE_FILTER_IGNORE

	completed_puzzle_view = TextureRect.new()
	completed_puzzle_view.texture = PUZZLE_TEXTURE
	completed_puzzle_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	completed_puzzle_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	completed_puzzle_view.mouse_filter = Control.MOUSE_FILTER_STOP
	completed_puzzle_view.modulate.a = 0.0
	var scale: float = _get_completed_puzzle_scale()
	completed_puzzle_view.size = PUZZLE_REFERENCE_SIZE * scale
	completed_puzzle_view.position = _get_completed_puzzle_origin(scale)
	completed_puzzle_view.gui_input.connect(func(event: InputEvent):
		if event is InputEventMouseButton:
			var mouse_event := event as InputEventMouseButton
			if mouse_event.button_index == MOUSE_BUTTON_LEFT and mouse_event.pressed:
				SceneRouter.go_dungeon()
	)
	puzzle_layer.add_child(completed_puzzle_view)

	completed_story_label = Label.new()
	completed_story_label.text = PUZZLE_COMPLETION_TEXT
	completed_story_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	completed_story_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	completed_story_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	completed_story_label.add_theme_font_override("font", MAIN_FONT)
	completed_story_label.add_theme_font_size_override("font_size", 30)
	completed_story_label.add_theme_color_override("font_color", Color(1, 1, 1, 0.92))
	completed_story_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.82))
	completed_story_label.add_theme_constant_override("shadow_offset_x", 2)
	completed_story_label.add_theme_constant_override("shadow_offset_y", 2)
	completed_story_label.set_anchors_preset(Control.PRESET_FULL_RECT)
	completed_story_label.offset_left = get_viewport_rect().size.x * 0.56
	completed_story_label.offset_top = get_viewport_rect().size.y * 0.12
	completed_story_label.offset_right = -get_viewport_rect().size.x * 0.08
	completed_story_label.offset_bottom = -get_viewport_rect().size.y * 0.12
	completed_story_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	completed_story_label.modulate.a = 0.0
	puzzle_layer.add_child(completed_story_label)

	var tween := create_tween()
	tween.set_parallel(true)
	for piece in puzzle_pieces:
		tween.tween_property(piece, "modulate:a", 0.0, 0.45)
	tween.tween_property(completed_puzzle_view, "modulate:a", 1.0, 0.65).set_delay(0.22)
	tween.tween_property(completed_story_label, "modulate:a", 1.0, PUZZLE_TEXT_FADE_SECONDS).set_delay(1.1)


func _get_puzzle_scale() -> float:
	var viewport_size: Vector2 = get_viewport_rect().size
	return min(viewport_size.x * 0.72 / PUZZLE_REFERENCE_SIZE.x, viewport_size.y * 0.86 / PUZZLE_REFERENCE_SIZE.y)


func _get_puzzle_origin(scale: float) -> Vector2:
	var viewport_size: Vector2 = get_viewport_rect().size
	return (viewport_size - PUZZLE_REFERENCE_SIZE * scale) * 0.5


func _get_completed_puzzle_scale() -> float:
	var viewport_size: Vector2 = get_viewport_rect().size
	return min(
		viewport_size.x * COMPLETED_PUZZLE_MAX_WIDTH_RATIO / PUZZLE_REFERENCE_SIZE.x,
		viewport_size.y * COMPLETED_PUZZLE_MAX_HEIGHT_RATIO / PUZZLE_REFERENCE_SIZE.y
	)


func _get_completed_puzzle_origin(scale: float) -> Vector2:
	var viewport_size: Vector2 = get_viewport_rect().size
	var puzzle_size := PUZZLE_REFERENCE_SIZE * scale
	return Vector2(viewport_size.x * 0.10, (viewport_size.y - puzzle_size.y) * 0.5)


func _get_design_scale() -> Vector2:
	var viewport_size: Vector2 = get_viewport_rect().size
	return Vector2(viewport_size.x / DESIGN_SIZE.x, viewport_size.y / DESIGN_SIZE.y)


func _build_hud() -> void:
	if hud_layer != null and is_instance_valid(hud_layer):
		return
	hud_layer = CanvasLayer.new()
	hud_layer.layer = 10
	add_child(hud_layer)

	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_PASS
	hud_layer.add_child(root)
	root.add_child(_make_design_texture_button(SETTINGS_ICON_TEXTURE, SETTINGS_BUTTON_RECT, _show_settings_layer))


func _show_settings_layer() -> void:
	if settings_layer != null and is_instance_valid(settings_layer):
		return
	settings_layer = CanvasLayer.new()
	settings_layer.layer = 20
	add_child(settings_layer)

	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	settings_layer.add_child(root)

	var background := TextureRect.new()
	background.texture = SETTING_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(background)

	root.add_child(_make_design_texture_button(BACK_LOBBY_ICON_TEXTURE, SETTINGS_BACK_RECT, _close_settings_layer))
	for item in SETTINGS_MENU_ITEMS:
		root.add_child(_make_settings_menu_item(item))


func _close_settings_layer() -> void:
	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.queue_free()
	settings_layer = null


func _make_settings_menu_item(item: Dictionary) -> TextureButton:
	var callback := Callable()
	if item.has("callback") and String(item["callback"]) == "go_lobby":
		callback = Callable(SceneRouter, "go_lobby")
	elif item.has("callback") and String(item["callback"]) == "go_save_load":
		callback = func(): SceneRouter.go_save_load(SceneRouter.DUNGEON_INTRO_VIDEO, true)
	else:
		callback = func():
			_show_settings_panel(String(item["panel_title"]), String(item["panel_type"]))
	var texture: Texture2D = item["texture"]
	var rect: Rect2 = item["rect"]
	return _make_design_texture_button(texture, rect, callback)


func _show_settings_panel(panel_title: String, panel_type: String) -> void:
	var panel: PlaceholderPanel = preload("res://scenes/common/PlaceholderPanel.tscn").instantiate()
	panel.setup(panel_title, panel_type)
	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.add_child(panel)
	else:
		add_child(panel)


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
	return position * _get_design_scale()


func _design_size_to_viewport(size: Vector2) -> Vector2:
	return size * _get_design_scale()
