extends Control

const MAIN_FONT := preload("res://assets/fonts/main.OTF")
const PANEL_OPEN := preload("res://assets/audio/button_click.mp3")
const BUTTON_CLICK_PATH := "res://assets/audio/button_click.mp3"
const HALL_TEXTURE := preload("res://assets/images/hall.png")
const CHANGLANG_TEXTURE := preload("res://assets/images/changlang.png")
const OBJECT_TEXTURE := preload("res://assets/images/object.png")
const CHAPTER1_OPENDOOR_FRAME_DIR := "res://assets/videos/chapter1_opendoor_frames"
const OPENDOOR_FRAME_RATE := 15.0
const SETTING_TEXTURE := preload("res://assets/images/setting.png")
const ITEM_TEXTURES: Array[Texture2D] = [
	preload("res://assets/images/1手电筒.png"),
	preload("res://assets/images/2病历.png"),
	preload("res://assets/images/3猫.png"),
]
const PLAYER_TEXTURES := {
	"up": preload("res://assets/images/背.png"),
	"down": preload("res://assets/images/正面.png"),
	"left": preload("res://assets/images/向左.png"),
	"right": preload("res://assets/images/向右.png"),
}
const SETTINGS_TEXTURE := preload("res://assets/icons/settings.png")
const BACK_LOBBY_TEXTURE := preload("res://assets/icons/back_lobby.png")
const BACK_LOBBY_TEXT_TEXTURE := preload("res://assets/icons/back_lobby1.png")
const SAVE_LOAD_TEXT_TEXTURE := preload("res://assets/icons/Save and Load.png")
const NPC_INQUIRY_TEXT_TEXTURE := preload("res://assets/icons/npc_archive1.png")
const SHOP_TEXT_TEXTURE := preload("res://assets/icons/shop.png")
const STORY_RECALL_TEXT_TEXTURE := preload("res://assets/icons/story_recall.png")
const INVENTORY_TEXTURE := preload("res://assets/icons/inventory.png")
const MOVE_IDLE_TEXTURE := preload("res://assets/icons/move.png")
const MOVE_TEXTURES := {
	"up": preload("res://assets/icons/move_up.png"),
	"down": preload("res://assets/icons/move_down.png"),
	"left": preload("res://assets/icons/move_left.png"),
	"right": preload("res://assets/icons/move_right.png"),
}
const MOVE_PRESSED_TEXTURES := {
	"up": preload("res://assets/icons/move_up1.png"),
	"down": preload("res://assets/icons/move_down1.png"),
	"left": preload("res://assets/icons/move_left1.png"),
	"right": preload("res://assets/icons/move_right1.png"),
}
const INTERACT_TEXTURE := preload("res://assets/icons/interact.png")
const INTERACT_ACTIVE_TEXTURE := preload("res://assets/icons/interact1.png")
const JUMP_TEXTURE := preload("res://assets/icons/jump.png")
const WALK_TEXTURE := preload("res://assets/icons/walk_state.png")
const RUN_TEXTURE := preload("res://assets/icons/run_state.png")
const RUN_SWITCH_TEXTURE := preload("res://assets/icons/run_switch.png")
const STAMINA_FULL_TEXTURE := preload("res://assets/icons/stamina_full.png")
const STAMINA_PARTIAL_TEXTURE := preload("res://assets/icons/stamina_partial.png")
const STAMINA_EMPTY_TEXTURE := preload("res://assets/icons/stamina_empty.png")
const DRIP_TEXTURE := preload("res://assets/images/点滴.png")
const SYRINGE_TEXTURE := preload("res://assets/images/针管.png")
const BED_TEXTURE := preload("res://assets/images/病床.png")
const AMBULANCE_TEXTURE := preload("res://assets/images/救护车.png")
const CHAPTER2_SAVE_FRAME_DIR := "res://assets/videos/save_frames"
const CHAPTER2_MAOCATCH_FRAME_DIR := "res://assets/videos/maocatch_frames"
const CHAPTER2_SAVE_FRAME_RATE := 60.0
const CHAPTER2_MAOCATCH_FRAME_RATE := 30.0
const DESIGN_SIZE := Vector2(2532, 1170)
const MEDICAL_RECORD_TEXT := "姓名：吴峰                 性别：男\n病史：血脂代谢异常，1型糖尿病\n病人状态：死亡\n死因：\n警方称，因机器故障注入过量胰岛素导致患者情绪失控，神志不清，出现幻觉后被病房内医疗设备杂乱电缆绊倒，从窗户跌下致其死亡。"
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
const PLAYER_START_POSITION := Vector2(320, 900)
const PLAYER_SIZE := Vector2(118, 118)
const STAGE3_PLAYER_SIZE := Vector2(276, 276)
const WALK_STEP := 72.0
const RUN_STEP := 128.0
const HELD_MOVE_INTERVAL := 0.14
const INTERACT_DISTANCE := 280.0
const OBJECT_LAYER_RECT := Rect2(410, 130, 1700, 820)
const OBJECT_SOURCE_SIZE := Vector2(1061, 714)
const DOOR_INTERACT_RECTS: Array[Rect2] = [
	Rect2(575, 58, 170, 170),
	Rect2(1160, 48, 190, 190),
]
const STAGE3_PLAYER_POSITION := Vector2(115, 637)
const STAGE3_GROUND_Y := 775.0
const STAGE3_JUMP_HEIGHT := 300.0
const STAGE3_JUMP_DURATION := 0.72
const STAGE3_OBSTACLE_SPEED := 285.0
const STAGE3_OBSTACLE_START_X := 2650.0
const STAGE3_OBSTACLE_SPACING := 720.0
const STAGE3_DAMAGE_X := 250.0
const STAGE3_DAMAGE_WIDTH := 120.0
const STAGE3_FINISH_X := 2350.0
const STAGE3_JUMP_FORWARD_STEP := 58.0
const AMBULANCE_START_POSITION := Vector2(-440, 725)
const AMBULANCE_SIZE := Vector2(520, 232)
const AMBULANCE_START_SPEED := 100.0
const AMBULANCE_ACCELERATION := 72.0
const AMBULANCE_DAMAGE_GAP := 115.0
const DRIP_JUMP_HEIGHT := 420.0
const DRIP_JUMP_SPEED := 2.35
const OBSTACLE_DATA: Array[Dictionary] = [
	{
		"id": "drip",
		"texture": DRIP_TEXTURE,
		"size": Vector2(86, 207),
		"ground_y": STAGE3_GROUND_Y - 207.0,
	},
	{
		"id": "syringe",
		"texture": SYRINGE_TEXTURE,
		"size": Vector2(220, 32),
		"ground_y": STAGE3_GROUND_Y - 180.0,
	},
	{
		"id": "bed",
		"texture": BED_TEXTURE,
		"size": Vector2(260, 215),
		"ground_y": STAGE3_GROUND_Y - 115.0,
	},
]
const ITEM_DATA := [
	{
		"id": "flashlight",
		"name": "手电筒",
		"texture_index": 0,
		"source_position": Vector2(0, 0),
		"source_size": Vector2(105, 80),
	},
	{
		"id": "medical_record",
		"name": "病历",
		"texture_index": 1,
		"source_position": Vector2(746, 452),
		"source_size": Vector2(150, 100),
	},
	{
		"id": "喵主子的赏赐",
		"name": "喵主子的赏赐",
		"texture_index": 2,
		"source_position": Vector2(960, 650),
		"source_size": Vector2(100, 64),
	},
]

var elapsed := 0.0
var current_stage := 2
var current_background_texture: Texture2D = HALL_TEXTURE
var time_label: Label
var panel_layer: CanvasLayer
var settings_layer: CanvasLayer
var sfx_player: AudioStreamPlayer
var hall_patch_layer: Control
var move_mode_icon: TextureRect
var world_layer: Control
var background_view: TextureRect
var hall_hint_label: Label
var chase_hint_label: Label
var object_layer: TextureRect
var player_view: TextureRect
var transition_layer: CanvasLayer
var transition_frame_view: TextureRect
var transition_frames: Array[Texture2D] = []
var transition_elapsed := 0.0
var transition_frame_index := 0
var move_pad_control: Control
var move_mode_control: Control
var interact_button: TextureButton
var jump_button: TextureButton
var stamina_view: TextureRect
var stage3_obstacle_layer: Control
var stage3_obstacles: Array[Dictionary] = []
var ambulance_view: TextureRect
var stage3_damage: int = 0
var stage3_running: bool = false
var ambulance_chase_running: bool = false
var ambulance_speed: float = 0.0
var ambulance_has_damaged: bool = false
var player_is_jumping: bool = false
var jump_tween: Tween
var is_running := false
var current_direction := ""
var held_move_direction := ""
var held_move_elapsed := 0.0
var is_interactable: bool = true
var item_views: Dictionary = {}
var collected_items: Array[Dictionary] = []
var available_directions := {
	"up": true,
	"down": true,
	"left": true,
	"right": true,
}


func _ready() -> void:
	panel_layer = CanvasLayer.new()
	add_child(panel_layer)
	_build_layout()
	SceneRouter.play_dungeon_bgm()


func _process(delta: float) -> void:
	elapsed += delta
	var total := int(elapsed)
	time_label.text = "%02d:%02d" % [int(total / 60), total % 60]
	_update_held_movement(delta)
	_update_open_door_video(delta)
	_update_stage3_obstacles(delta)
	_update_ambulance_chase(delta)


func _unhandled_input(event: InputEvent) -> void:
	if event is not InputEventKey:
		return
	var key_event := event as InputEventKey
	if key_event.echo:
		return
	var direction := _get_keyboard_direction(key_event)
	if direction == "":
		return
	get_viewport().set_input_as_handled()
	if key_event.pressed:
		_start_held_movement(direction)
	else:
		_stop_held_movement(direction)


func _build_layout() -> void:
	var root := UiFactory.make_root()
	add_child(root)

	background_view = TextureRect.new()
	background_view.texture = current_background_texture
	background_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	background_view.set_anchors_preset(Control.PRESET_FULL_RECT)
	background_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(background_view)

	hall_hint_label = Label.new()
	hall_hint_label.text = "大厅有三个关键信息，你会找到他们吗？"
	hall_hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hall_hint_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hall_hint_label.add_theme_font_override("font", MAIN_FONT)
	hall_hint_label.add_theme_font_size_override("font_size", 28)
	hall_hint_label.add_theme_color_override("font_color", Color(1, 1, 1, 0.86))
	hall_hint_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.65))
	hall_hint_label.add_theme_constant_override("shadow_offset_x", 2)
	hall_hint_label.add_theme_constant_override("shadow_offset_y", 2)
	hall_hint_label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	hall_hint_label.offset_left = 0
	hall_hint_label.offset_top = -88
	hall_hint_label.offset_right = 0
	hall_hint_label.offset_bottom = -42
	hall_hint_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(hall_hint_label)

	chase_hint_label = Label.new()
	chase_hint_label.text = "快逃，不要碰到他们！！"
	chase_hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	chase_hint_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	chase_hint_label.add_theme_font_override("font", MAIN_FONT)
	chase_hint_label.add_theme_font_size_override("font_size", 30)
	chase_hint_label.add_theme_color_override("font_color", Color(1, 1, 1, 0.9))
	chase_hint_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.7))
	chase_hint_label.add_theme_constant_override("shadow_offset_x", 2)
	chase_hint_label.add_theme_constant_override("shadow_offset_y", 2)
	chase_hint_label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	chase_hint_label.offset_left = 0
	chase_hint_label.offset_top = -88
	chase_hint_label.offset_right = 0
	chase_hint_label.offset_bottom = -42
	chase_hint_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chase_hint_label.visible = false
	root.add_child(chase_hint_label)

	world_layer = Control.new()
	world_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	world_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(world_layer)
	_add_world_items()
	_add_player()

	time_label = Label.new()
	time_label.text = "00:00"
	time_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	time_label.add_theme_font_override("font", MAIN_FONT)
	time_label.add_theme_font_size_override("font_size", 34)
	time_label.add_theme_color_override("font_color", Color.WHITE)
	time_label.set_anchors_preset(Control.PRESET_TOP_WIDE)
	time_label.offset_top = 58
	time_label.offset_bottom = 112
	root.add_child(time_label)

	var right_menu := VBoxContainer.new()
	right_menu.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	right_menu.offset_left = -262
	right_menu.offset_top = 74
	right_menu.offset_right = -88
	right_menu.offset_bottom = 310
	right_menu.add_theme_constant_override("separation", 24)
	root.add_child(right_menu)
	right_menu.add_child(_make_icon_button("\u8bbe\u7f6e", SETTINGS_TEXTURE, _show_settings_layer, Vector2(92, 82), true))
	right_menu.add_child(_make_icon_button("", INVENTORY_TEXTURE, _show_inventory_panel, Vector2(140, 118), false))

	move_pad_control = Control.new()
	move_pad_control.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	move_pad_control.offset_left = 138
	move_pad_control.offset_top = -520
	move_pad_control.offset_right = 735
	move_pad_control.offset_bottom = -72
	root.add_child(move_pad_control)

	var center := TextureRect.new()
	center.texture = MOVE_IDLE_TEXTURE
	center.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	center.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center.position = Vector2(50, 38)
	center.size = Vector2(496, 416)
	move_pad_control.add_child(center)
	_add_move_control(move_pad_control, "up", Vector2(241, 38), Vector2(115, 166), Vector2(184, -2), Vector2(230, 230), Vector2(216, 0), Vector2(190, 228))
	_add_move_control(move_pad_control, "left", Vector2(50, 188), Vector2(166, 115), Vector2(10, 131), Vector2(230, 230), Vector2(0, 156), Vector2(250, 190))
	_add_move_control(move_pad_control, "right", Vector2(380, 188), Vector2(166, 115), Vector2(360, 131), Vector2(230, 230), Vector2(346, 156), Vector2(250, 190))
	_add_move_control(move_pad_control, "down", Vector2(241, 288), Vector2(115, 166), Vector2(184, 266), Vector2(230, 230), Vector2(216, 246), Vector2(190, 228))

	interact_button = TextureButton.new()
	interact_button.texture_normal = INTERACT_TEXTURE
	interact_button.texture_hover = INTERACT_TEXTURE
	interact_button.texture_pressed = INTERACT_ACTIVE_TEXTURE
	interact_button.ignore_texture_size = true
	interact_button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	interact_button.disabled = not is_interactable
	interact_button.pressed.connect(_try_collect_nearby_item)
	interact_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	interact_button.offset_left = -493
	interact_button.offset_top = -352
	interact_button.offset_right = -150
	interact_button.offset_bottom = -55
	root.add_child(interact_button)

	jump_button = TextureButton.new()
	jump_button.texture_normal = JUMP_TEXTURE
	jump_button.texture_hover = JUMP_TEXTURE
	jump_button.texture_pressed = JUMP_TEXTURE
	jump_button.ignore_texture_size = true
	jump_button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	jump_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	jump_button.offset_left = -395
	jump_button.offset_top = -520
	jump_button.offset_right = -245
	jump_button.offset_bottom = -370
	jump_button.visible = false
	jump_button.pressed.connect(_stage3_jump)
	root.add_child(jump_button)

	stamina_view = TextureRect.new()
	stamina_view.texture = STAMINA_FULL_TEXTURE
	stamina_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	stamina_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	stamina_view.position = _design_to_viewport(Vector2(42, 42))
	stamina_view.size = _design_size_to_viewport(Vector2(219, 35))
	stamina_view.visible = false
	root.add_child(stamina_view)

	stage3_obstacle_layer = Control.new()
	stage3_obstacle_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	stage3_obstacle_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(stage3_obstacle_layer)

	move_mode_control = _make_move_mode_control()
	move_mode_control.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	move_mode_control.offset_left = -655
	move_mode_control.offset_top = -170
	move_mode_control.offset_right = -525
	move_mode_control.offset_bottom = -55
	root.add_child(move_mode_control)

	sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = load(BUTTON_CLICK_PATH)
	add_child(sfx_player)


func _add_world_items() -> void:
	object_layer = TextureRect.new()
	object_layer.texture = OBJECT_TEXTURE
	object_layer.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	object_layer.stretch_mode = TextureRect.STRETCH_SCALE
	object_layer.position = _design_to_viewport(OBJECT_LAYER_RECT.position)
	object_layer.size = _design_size_to_viewport(OBJECT_LAYER_RECT.size)
	object_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	world_layer.add_child(object_layer)

	for data in ITEM_DATA:
		var source_position: Vector2 = data["source_position"]
		var source_size: Vector2 = data["source_size"]
		var item_rect: Rect2 = _object_source_to_viewport_rect(source_position, source_size)
		var item := Control.new()
		item.position = item_rect.position
		item.size = item_rect.size
		item.mouse_filter = Control.MOUSE_FILTER_IGNORE
		world_layer.add_child(item)
		item_views[String(data["id"])] = item


func _add_player() -> void:
	player_view = TextureRect.new()
	player_view.texture = PLAYER_TEXTURES["up"]
	player_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	player_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	player_view.position = _design_to_viewport(PLAYER_START_POSITION)
	player_view.size = _design_size_to_viewport(PLAYER_SIZE)
	player_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	world_layer.add_child(player_view)


func _add_move_control(parent: Control, direction: String, overlay_position: Vector2, overlay_size: Vector2, pressed_position: Vector2, pressed_size: Vector2, hit_position: Vector2, hit_size: Vector2) -> void:
	var available: bool = bool(available_directions.get(direction, false))
	var normal_overlay := TextureRect.new()
	normal_overlay.texture = MOVE_TEXTURES[direction] if available else null
	normal_overlay.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	normal_overlay.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	normal_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	normal_overlay.position = overlay_position
	normal_overlay.size = overlay_size
	normal_overlay.visible = available
	parent.add_child(normal_overlay)

	var pressed_overlay := TextureRect.new()
	pressed_overlay.texture = MOVE_PRESSED_TEXTURES[direction]
	pressed_overlay.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pressed_overlay.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	pressed_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pressed_overlay.position = pressed_position
	pressed_overlay.size = pressed_size
	pressed_overlay.visible = false
	parent.add_child(pressed_overlay)

	var button := TextureButton.new()
	button.disabled = not available
	button.position = hit_position
	button.size = hit_size
	button.button_down.connect(func():
		pressed_overlay.visible = available
		_start_held_movement(direction)
	)
	button.button_up.connect(func():
		pressed_overlay.visible = false
		_stop_held_movement(direction)
	)
	button.mouse_exited.connect(func():
		pressed_overlay.visible = false
		_stop_held_movement(direction)
	)
	parent.add_child(button)


func _make_move_mode_control() -> Control:
	var control := Control.new()
	control.custom_minimum_size = Vector2(130, 115)

	var ring := TextureRect.new()
	ring.texture = RUN_SWITCH_TEXTURE
	ring.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ring.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ring.set_anchors_preset(Control.PRESET_FULL_RECT)
	control.add_child(ring)

	move_mode_icon = TextureRect.new()
	move_mode_icon.texture = WALK_TEXTURE
	move_mode_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	move_mode_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	move_mode_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	move_mode_icon.set_anchors_preset(Control.PRESET_CENTER)
	move_mode_icon.offset_left = -26
	move_mode_icon.offset_top = -32
	move_mode_icon.offset_right = 26
	move_mode_icon.offset_bottom = 32
	control.add_child(move_mode_icon)

	var button := Button.new()
	button.flat = true
	button.focus_mode = Control.FOCUS_NONE
	button.set_anchors_preset(Control.PRESET_FULL_RECT)
	button.pressed.connect(_toggle_run_mode)
	control.add_child(button)
	return control


func _make_icon_button(label_text: String, texture: Texture2D, callback: Callable, icon_size: Vector2, show_label: bool) -> VBoxContainer:
	var box := VBoxContainer.new()
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 4)
	box.custom_minimum_size = Vector2(maxf(115.0, icon_size.x), icon_size.y + (32 if show_label else 0))

	var button := TextureButton.new()
	button.texture_normal = texture
	button.texture_hover = texture
	button.texture_pressed = texture
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.custom_minimum_size = icon_size
	button.pressed.connect(callback)
	box.add_child(button)

	if not show_label:
		return box

	var label := Label.new()
	label.text = label_text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", 28)
	label.add_theme_color_override("font_color", Color.WHITE)
	box.add_child(label)

	return box


func _show_settings_layer() -> void:
	_play_panel_open()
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

	root.add_child(_make_design_texture_button(BACK_LOBBY_TEXTURE, SETTINGS_BACK_RECT, _close_settings_layer))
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
		callback = func(): SceneRouter.go_save_load(SceneRouter.DUNGEON)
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
		panel_layer.add_child(panel)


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


func _show_panel(panel_title: String, panel_type: String) -> void:
	_play_panel_open()
	var panel: PlaceholderPanel = preload("res://scenes/common/PlaceholderPanel.tscn").instantiate()
	panel.setup(panel_title, panel_type)
	panel_layer.add_child(panel)


func _show_inventory_panel() -> void:
	_play_panel_open()
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -430
	panel.offset_top = -260
	panel.offset_right = 430
	panel.offset_bottom = 260
	panel_layer.add_child(panel)

	var page := VBoxContainer.new()
	page.add_theme_constant_override("separation", 24)
	page.custom_minimum_size = Vector2(860, 520)
	panel.add_child(page)

	var header := HBoxContainer.new()
	header.alignment = BoxContainer.ALIGNMENT_CENTER
	page.add_child(header)

	var title := Label.new()
	title.text = "背包"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_override("font", MAIN_FONT)
	title.add_theme_font_size_override("font_size", 38)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)

	var close_button := Button.new()
	close_button.text = "关闭"
	close_button.focus_mode = Control.FOCUS_NONE
	close_button.pressed.connect(panel.queue_free)
	header.add_child(close_button)

	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 28)
	grid.add_theme_constant_override("v_separation", 28)
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.size_flags_vertical = Control.SIZE_EXPAND_FILL
	page.add_child(grid)

	if collected_items.is_empty():
		var empty := Label.new()
		empty.text = "还没有收集到物品"
		empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		empty.add_theme_font_override("font", MAIN_FONT)
		empty.add_theme_font_size_override("font_size", 30)
		empty.custom_minimum_size = Vector2(780, 320)
		grid.add_child(empty)
		return

	for data in collected_items:
		grid.add_child(_make_inventory_slot(data))


func _make_inventory_slot(data: Dictionary) -> Control:
	var slot := VBoxContainer.new()
	slot.alignment = BoxContainer.ALIGNMENT_CENTER
	slot.add_theme_constant_override("separation", 8)
	slot.custom_minimum_size = Vector2(230, 210)

	var icon := TextureRect.new()
	icon.texture = ITEM_TEXTURES[int(data["texture_index"])]
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.custom_minimum_size = Vector2(170, 130)
	slot.add_child(icon)

	var label := Label.new()
	label.text = String(data["name"])
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", 24)
	slot.add_child(label)
	return slot


func _move_direction(direction: String, play_sfx: bool = true) -> void:
	if current_stage == 3:
		return
	if not bool(available_directions.get(direction, false)):
		return
	if play_sfx and sfx_player != null and sfx_player.stream != null:
		sfx_player.play()
	current_direction = direction
	if player_view == null:
		return
	player_view.texture = PLAYER_TEXTURES.get(direction, PLAYER_TEXTURES["up"])
	var delta := Vector2.ZERO
	match direction:
		"up":
			delta.y = -1
		"down":
			delta.y = 1
		"left":
			delta.x = -1
		"right":
			delta.x = 1
	var step := RUN_STEP if is_running else WALK_STEP
	player_view.position = _clamp_player_position(player_view.position + delta * step)


func _start_held_movement(direction: String) -> void:
	if current_stage == 3:
		return
	if not bool(available_directions.get(direction, false)):
		return
	held_move_direction = direction
	held_move_elapsed = 0.0
	_move_direction(direction)


func _stop_held_movement(direction: String) -> void:
	if held_move_direction == direction:
		held_move_direction = ""
		held_move_elapsed = 0.0


func _update_held_movement(delta: float) -> void:
	if held_move_direction == "" or current_stage == 3:
		return
	held_move_elapsed += delta
	while held_move_elapsed >= HELD_MOVE_INTERVAL:
		held_move_elapsed -= HELD_MOVE_INTERVAL
		_move_direction(held_move_direction, false)


func _get_keyboard_direction(event: InputEventKey) -> String:
	match event.physical_keycode:
		KEY_W, KEY_UP:
			return "up"
		KEY_A, KEY_LEFT:
			return "left"
		KEY_S, KEY_DOWN:
			return "down"
		KEY_D, KEY_RIGHT:
			return "right"
	return ""


func _toggle_run_mode() -> void:
	if sfx_player != null and sfx_player.stream != null:
		sfx_player.play()
	is_running = not is_running
	if move_mode_icon == null:
		return
	move_mode_icon.texture = RUN_TEXTURE if is_running else WALK_TEXTURE


func _try_collect_nearby_item() -> void:
	if sfx_player != null and sfx_player.stream != null:
		sfx_player.play()
	if _is_near_stage_door():
		_play_open_door_video()
		return
	var nearest := _get_nearby_uncollected_item()
	if nearest.is_empty():
		UiFactory.show_message(self, "交互", "附近没有可收集的物品。")
		return
	_collect_item(nearest)


func _get_nearby_uncollected_item() -> Dictionary:
	var nearest: Dictionary = {}
	var nearest_distance: float = INF
	var player_center: Vector2 = player_view.position + player_view.size * 0.5
	for data in ITEM_DATA:
		var id: String = String(data["id"])
		if _has_collected_item(id):
			continue
		var item_view := item_views.get(id) as Control
		if item_view == null or not is_instance_valid(item_view):
			continue
		var item_center: Vector2 = item_view.position + item_view.size * 0.5
		var distance: float = player_center.distance_to(item_center)
		if distance <= INTERACT_DISTANCE and distance < nearest_distance:
			nearest = data
			nearest_distance = distance
	return nearest


func _collect_item(data: Dictionary) -> void:
	collected_items.append(data)
	var id: String = String(data["id"])
	GameState.add_item(id)
	SaveManager.save_game()
	var item_view := item_views.get(id) as Control
	if item_view != null and is_instance_valid(item_view):
		_hide_collected_object_patch(item_view.position, item_view.size)
		item_view.queue_free()
	var after_collect := Callable()
	if id == "medical_record":
		after_collect = Callable(self, "_show_medical_record_popup")
	_show_item_collect_animation(data, after_collect)


func _is_near_stage_door() -> bool:
	if current_stage != 2 or player_view == null:
		return false
	var player_center: Vector2 = player_view.position + player_view.size * 0.5
	for door_rect in DOOR_INTERACT_RECTS:
		var viewport_rect: Rect2 = Rect2(_design_to_viewport(door_rect.position), _design_size_to_viewport(door_rect.size))
		var door_center: Vector2 = viewport_rect.position + viewport_rect.size * 0.5
		if player_center.distance_to(door_center) <= INTERACT_DISTANCE:
			return true
	return false


func _play_open_door_video() -> void:
	if transition_layer != null and is_instance_valid(transition_layer):
		return
	SceneRouter.stop_dungeon_bgm()
	transition_frames = _load_texture_frames(CHAPTER1_OPENDOOR_FRAME_DIR)
	if transition_frames.is_empty():
		_enter_third_stage()
		return

	transition_layer = CanvasLayer.new()
	transition_layer.layer = 40
	add_child(transition_layer)

	transition_frame_view = TextureRect.new()
	transition_frame_view.texture = transition_frames[0]
	transition_frame_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	transition_frame_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	transition_frame_view.set_anchors_preset(Control.PRESET_FULL_RECT)
	transition_frame_view.mouse_filter = Control.MOUSE_FILTER_STOP
	transition_layer.add_child(transition_frame_view)
	transition_elapsed = 0.0
	transition_frame_index = 0


func _update_open_door_video(delta: float) -> void:
	if transition_layer == null or not is_instance_valid(transition_layer):
		return
	if transition_frames.is_empty() or transition_frame_view == null or not is_instance_valid(transition_frame_view):
		_enter_third_stage()
		return
	transition_elapsed += delta
	var next_index: int = int(transition_elapsed * OPENDOOR_FRAME_RATE)
	if next_index >= transition_frames.size():
		_enter_third_stage()
		return
	if next_index != transition_frame_index:
		transition_frame_index = next_index
		transition_frame_view.texture = transition_frames[transition_frame_index]


func _load_texture_frames(frame_dir: String) -> Array[Texture2D]:
	var loaded_frames: Array[Texture2D] = []
	var dir := DirAccess.open(frame_dir)
	if dir == null:
		return loaded_frames
	var file_names: PackedStringArray = dir.get_files()
	file_names.sort()
	for file_name in file_names:
		var lower_name: String = file_name.to_lower()
		if not lower_name.ends_with(".jpg") and not lower_name.ends_with(".png"):
			continue
		var frame_path: String = "%s/%s" % [frame_dir, file_name]
		var texture: Texture2D = load(frame_path) as Texture2D
		if texture == null:
			texture = _load_image_texture(frame_path)
		if texture != null:
			loaded_frames.append(texture)
	return loaded_frames


func _load_image_texture(path: String) -> Texture2D:
	var image := Image.new()
	if image.load(path) != OK:
		return null
	return ImageTexture.create_from_image(image)


func _enter_third_stage() -> void:
	SceneRouter.play_chase_bgm()
	if transition_layer != null and is_instance_valid(transition_layer):
		transition_layer.queue_free()
	transition_layer = null
	transition_frame_view = null
	transition_frames.clear()
	transition_elapsed = 0.0
	transition_frame_index = 0
	current_stage = 3
	current_background_texture = CHANGLANG_TEXTURE
	if background_view != null:
		background_view.texture = current_background_texture
	if object_layer != null:
		object_layer.visible = false
	if hall_patch_layer != null and is_instance_valid(hall_patch_layer):
		hall_patch_layer.queue_free()
	hall_patch_layer = null
	if hall_hint_label != null:
		hall_hint_label.visible = false
	if chase_hint_label != null:
		chase_hint_label.visible = true
	for item_view in item_views.values():
		if item_view != null and is_instance_valid(item_view):
			item_view.queue_free()
	item_views.clear()
	if player_view != null:
		player_view.size = _design_size_to_viewport(STAGE3_PLAYER_SIZE)
		player_view.position = _design_to_viewport(STAGE3_PLAYER_POSITION)
		player_view.texture = PLAYER_TEXTURES["right"]
	if move_pad_control != null:
		move_pad_control.visible = false
	if move_mode_control != null:
		move_mode_control.visible = false
	if interact_button != null:
		interact_button.disabled = true
	if jump_button != null:
		jump_button.visible = true
	if stamina_view != null:
		stamina_view.visible = true
		stamina_view.texture = STAMINA_FULL_TEXTURE
	GameState.set_changlang_stamina_state("full")
	SaveManager.save_game()
	_start_stage3_obstacles()


func _start_stage3_obstacles() -> void:
	stage3_damage = 0
	stage3_running = true
	ambulance_chase_running = false
	ambulance_speed = AMBULANCE_START_SPEED
	ambulance_has_damaged = false
	player_is_jumping = false
	stage3_obstacles.clear()
	for child in stage3_obstacle_layer.get_children():
		child.queue_free()

	var obstacle_pool: Array = OBSTACLE_DATA.duplicate()
	obstacle_pool.shuffle()
	for index in range(mini(2, obstacle_pool.size())):
		var obstacle_data: Dictionary = obstacle_pool[index]
		var view := TextureRect.new()
		view.texture = obstacle_data["texture"] as Texture2D
		view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		var obstacle_size: Vector2 = obstacle_data["size"]
		var obstacle_ground_y: float = float(obstacle_data["ground_y"])
		view.size = _design_size_to_viewport(obstacle_size)
		view.position = _design_to_viewport(Vector2(
			STAGE3_OBSTACLE_START_X + STAGE3_OBSTACLE_SPACING * float(index),
			obstacle_ground_y
		))
		view.mouse_filter = Control.MOUSE_FILTER_IGNORE
		stage3_obstacle_layer.add_child(view)
		stage3_obstacles.append({
			"id": String(obstacle_data["id"]),
			"view": view,
			"base_y": view.position.y,
			"elapsed": 0.0,
			"scored": false,
		})


func _stage3_jump() -> void:
	if current_stage != 3 or player_view == null:
		return
	if sfx_player != null and sfx_player.stream != null:
		sfx_player.play()
	if ambulance_chase_running:
		_advance_stage3_player()
		return
	if player_is_jumping:
		return
	player_is_jumping = true
	var start_position: Vector2 = _design_to_viewport(STAGE3_PLAYER_POSITION)
	var apex_position: Vector2 = _design_to_viewport(STAGE3_PLAYER_POSITION - Vector2(0, STAGE3_JUMP_HEIGHT))
	if jump_tween != null and jump_tween.is_valid():
		jump_tween.kill()
	jump_tween = create_tween()
	jump_tween.set_trans(Tween.TRANS_SINE)
	jump_tween.set_ease(Tween.EASE_OUT)
	jump_tween.tween_property(player_view, "position", apex_position, STAGE3_JUMP_DURATION * 0.5)
	jump_tween.set_ease(Tween.EASE_IN)
	jump_tween.tween_property(player_view, "position", start_position, STAGE3_JUMP_DURATION * 0.5)
	jump_tween.tween_callback(func():
		player_is_jumping = false
		if player_view != null:
			player_view.position = start_position
	)


func _update_stage3_obstacles(delta: float) -> void:
	if not stage3_running or current_stage != 3:
		return
	var all_finished: bool = true
	for obstacle in stage3_obstacles:
		var view := obstacle.get("view") as TextureRect
		if view == null or not is_instance_valid(view):
			continue
		view.position.x -= STAGE3_OBSTACLE_SPEED * delta * _get_viewport_scale().x
		if String(obstacle["id"]) == "drip":
			obstacle["elapsed"] = float(obstacle["elapsed"]) + delta
			var lift: float = maxf(0.0, sin(float(obstacle["elapsed"]) * TAU * DRIP_JUMP_SPEED))
			view.position.y = float(obstacle["base_y"]) - _design_size_to_viewport(Vector2(0, DRIP_JUMP_HEIGHT * lift)).y
		if not bool(obstacle["scored"]) and _stage3_should_score_obstacle(view):
			obstacle["scored"] = true
			_resolve_stage3_obstacle(obstacle)
		if view.position.x + view.size.x > -50.0:
			all_finished = false
	if all_finished:
		stage3_running = false
		_start_ambulance_chase()


func _stage3_should_score_obstacle(view: TextureRect) -> bool:
	var damage_x: float = _design_to_viewport(Vector2(STAGE3_DAMAGE_X, 0)).x
	var damage_width: float = _design_size_to_viewport(Vector2(STAGE3_DAMAGE_WIDTH, 0)).x
	var obstacle_center_x: float = view.position.x + view.size.x * 0.5
	return obstacle_center_x >= damage_x and obstacle_center_x <= damage_x + damage_width


func _resolve_stage3_obstacle(obstacle: Dictionary) -> void:
	var obstacle_id: String = String(obstacle["id"])
	match obstacle_id:
		"drip":
			var view := obstacle.get("view") as TextureRect
			var is_drip_lifted: bool = view != null and view.position.y < float(obstacle["base_y"]) - _design_size_to_viewport(Vector2(0, DRIP_JUMP_HEIGHT * 0.45)).y
			if not is_drip_lifted or player_is_jumping:
				_apply_stage3_damage()
		"syringe":
			if player_is_jumping:
				_apply_stage3_damage()
		"bed":
			if not player_is_jumping:
				_apply_stage3_damage()


func _apply_stage3_damage() -> void:
	stage3_damage = clampi(stage3_damage + 1, 0, 2)
	if stamina_view == null:
		return
	if stage3_damage <= 0:
		stamina_view.texture = STAMINA_FULL_TEXTURE
		GameState.set_changlang_stamina_state("full")
	elif stage3_damage == 1:
		stamina_view.texture = STAMINA_PARTIAL_TEXTURE
		GameState.set_changlang_stamina_state("partial")
	else:
		stamina_view.texture = STAMINA_EMPTY_TEXTURE
		GameState.set_changlang_stamina_state("empty")
	SaveManager.save_game()


func _start_ambulance_chase() -> void:
	if ambulance_chase_running:
		return
	ambulance_chase_running = true
	ambulance_speed = AMBULANCE_START_SPEED
	ambulance_has_damaged = false
	ambulance_view = TextureRect.new()
	ambulance_view.texture = AMBULANCE_TEXTURE
	ambulance_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ambulance_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ambulance_view.position = _design_to_viewport(AMBULANCE_START_POSITION)
	ambulance_view.size = _design_size_to_viewport(AMBULANCE_SIZE)
	ambulance_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage3_obstacle_layer.add_child(ambulance_view)


func _advance_stage3_player() -> void:
	var position: Vector2 = player_view.position
	position.x = minf(position.x + _design_size_to_viewport(Vector2(STAGE3_JUMP_FORWARD_STEP, 0)).x, _design_to_viewport(Vector2(STAGE3_FINISH_X, 0)).x)
	player_view.position = position
	if position.x >= _design_to_viewport(Vector2(STAGE3_FINISH_X, 0)).x:
		_finish_stage3_blackout()


func _update_ambulance_chase(delta: float) -> void:
	if not ambulance_chase_running or current_stage != 3 or ambulance_view == null or not is_instance_valid(ambulance_view):
		return
	ambulance_speed += AMBULANCE_ACCELERATION * delta
	ambulance_view.position.x += ambulance_speed * delta * _get_viewport_scale().x
	if not ambulance_has_damaged and player_view != null:
		var ambulance_front_x: float = ambulance_view.position.x + ambulance_view.size.x
		var player_back_x: float = player_view.position.x
		if ambulance_front_x >= player_back_x - _design_size_to_viewport(Vector2(AMBULANCE_DAMAGE_GAP, 0)).x:
			ambulance_has_damaged = true
			_apply_stage3_damage()


func _finish_stage3_blackout() -> void:
	SceneRouter.stop_chase_bgm()
	ambulance_chase_running = false
	stage3_running = false
	SaveManager.save_game()
	var blackout := ColorRect.new()
	blackout.color = Color.BLACK
	blackout.set_anchors_preset(Control.PRESET_FULL_RECT)
	blackout.mouse_filter = Control.MOUSE_FILTER_STOP
	panel_layer.add_child(blackout)
	if jump_button != null:
		jump_button.disabled = true
	_start_chapter2_blackout_preload()


func _start_chapter2_blackout_preload() -> void:
	var has_cat := GameState.has_item(GameState.CAT_REWARD_ITEM_ID) or GameState.has_item(GameState.LEGACY_CAT_ITEM_ID)
	var frame_dir := CHAPTER2_SAVE_FRAME_DIR if has_cat else CHAPTER2_MAOCATCH_FRAME_DIR
	var frame_rate := CHAPTER2_SAVE_FRAME_RATE if has_cat else CHAPTER2_MAOCATCH_FRAME_RATE
	Chapter2Preload.begin_intro_preload(frame_dir, frame_rate, "cat_intro")
	Chapter2Preload.load_some(16)
	var timer := get_tree().create_timer(0.15)
	timer.timeout.connect(SceneRouter.go_chapter2)


func _has_collected_item(id: String) -> bool:
	for data in collected_items:
		if String(data["id"]) == id:
			return true
	return false


func _hide_collected_object_patch(position: Vector2, size: Vector2) -> void:
	if hall_patch_layer == null or not is_instance_valid(hall_patch_layer):
		hall_patch_layer = Control.new()
		hall_patch_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
		hall_patch_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
		world_layer.add_child(hall_patch_layer)
	var viewport_size := get_viewport_rect().size
	var source_position := Vector2i(
		int(position.x / viewport_size.x * float(current_background_texture.get_width())),
		int(position.y / viewport_size.y * float(current_background_texture.get_height()))
	)
	var source_size := Vector2i(
		int(size.x / viewport_size.x * float(current_background_texture.get_width())),
		int(size.y / viewport_size.y * float(current_background_texture.get_height()))
	)
	source_size.x = maxi(1, source_size.x)
	source_size.y = maxi(1, source_size.y)
	var patch_image := current_background_texture.get_image().get_region(Rect2i(source_position, source_size))
	var patch := TextureRect.new()
	patch.texture = ImageTexture.create_from_image(patch_image)
	patch.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	patch.stretch_mode = TextureRect.STRETCH_SCALE
	patch.position = position
	patch.size = size
	patch.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hall_patch_layer.add_child(patch)
	if player_view != null:
		player_view.move_to_front()


func _show_item_collect_animation(data: Dictionary, finished_callback: Callable = Callable()) -> void:
	var layer := Control.new()
	layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel_layer.add_child(layer)

	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.38)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(shade)

	var icon := TextureRect.new()
	icon.texture = ITEM_TEXTURES[int(data["texture_index"])]
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.set_anchors_preset(Control.PRESET_CENTER)
	icon.offset_left = -260
	icon.offset_top = -190
	icon.offset_right = 260
	icon.offset_bottom = 190
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	icon.modulate.a = 0.0
	icon.scale = Vector2(0.82, 0.82)
	layer.add_child(icon)

	var tween := create_tween()
	tween.set_parallel(false)
	tween.tween_property(icon, "modulate:a", 1.0, 0.18)
	tween.parallel().tween_property(icon, "scale", Vector2.ONE, 0.18)
	tween.tween_interval(0.35)
	tween.tween_property(layer, "modulate:a", 0.0, 0.45)
	tween.tween_callback(layer.queue_free)
	if finished_callback.is_valid():
		tween.tween_callback(finished_callback)


func _show_medical_record_popup() -> void:
	var dialog := AcceptDialog.new()
	dialog.title = "病例信息"
	dialog.dialog_text = MEDICAL_RECORD_TEXT
	dialog.add_theme_font_override("font", MAIN_FONT)
	dialog.add_theme_font_size_override("font_size", 72)
	dialog.add_theme_color_override("font_color", Color.WHITE)
	add_child(dialog)
	dialog.confirmed.connect(dialog.queue_free)
	dialog.canceled.connect(dialog.queue_free)
	dialog.popup_centered(Vector2i(760, 420))


func _clamp_player_position(position: Vector2) -> Vector2:
	var viewport_size: Vector2 = get_viewport_rect().size
	return Vector2(
		clampf(position.x, 0.0, maxf(0.0, viewport_size.x - player_view.size.x)),
		clampf(position.y, 0.0, maxf(0.0, viewport_size.y - player_view.size.y))
	)


func _design_to_viewport(position: Vector2) -> Vector2:
	return position * _get_viewport_scale()


func _design_size_to_viewport(size: Vector2) -> Vector2:
	return size * _get_viewport_scale()


func _object_source_to_viewport_rect(source_position: Vector2, source_size: Vector2) -> Rect2:
	var design_position := OBJECT_LAYER_RECT.position + Vector2(
		source_position.x / OBJECT_SOURCE_SIZE.x * OBJECT_LAYER_RECT.size.x,
		source_position.y / OBJECT_SOURCE_SIZE.y * OBJECT_LAYER_RECT.size.y
	)
	var design_size := Vector2(
		source_size.x / OBJECT_SOURCE_SIZE.x * OBJECT_LAYER_RECT.size.x,
		source_size.y / OBJECT_SOURCE_SIZE.y * OBJECT_LAYER_RECT.size.y
	)
	return Rect2(_design_to_viewport(design_position), _design_size_to_viewport(design_size))


func _get_viewport_scale() -> Vector2:
	var viewport_size := get_viewport_rect().size
	return Vector2(viewport_size.x / DESIGN_SIZE.x, viewport_size.y / DESIGN_SIZE.y)


func _play_panel_open() -> void:
	var player := AudioStreamPlayer.new()
	player.stream = PANEL_OPEN
	add_child(player)
	player.finished.connect(player.queue_free)
	player.play()
