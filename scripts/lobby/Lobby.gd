extends Control

const LOBBY_BGM := preload("res://assets/audio/lobby_bgm.mp3")
const MAIN_FONT := preload("res://assets/fonts/main.OTF")
const TITLE_FONT := preload("res://assets/fonts/title.otf")
const BACKGROUND_TEXTURE := preload("res://assets/images/lobby_background.png")
const PLAYER_INFO_TEXTURE := preload("res://assets/icons/player_info.png")
const DEFAULT_AVATAR_TEXTURE := preload("res://assets/icons/avatar_default_circle.png")
const MALE_AVATAR_TEXTURE := preload("res://assets/icons/avatar_male_circle.png")
const FEMALE_AVATAR_TEXTURE := preload("res://assets/icons/avatar_female_circle.png")
const RANKING_TEXTURE := preload("res://assets/icons/ranking.png")
const ACHIEVEMENT_TEXTURE := preload("res://assets/icons/achievement.png")
const FRIENDS_TEXTURE := preload("res://assets/icons/friends.png")
const NOTICE_TEXTURE := preload("res://assets/icons/notice.png")
const GACHA_TEXTURE := preload("res://assets/icons/gacha.png")
const CHECKIN_TEXTURE := preload("res://assets/icons/checkin.png")
const NPC_ARCHIVE_TEXTURE := preload("res://assets/icons/npc_archive.png")
const INVENTORY_TEXTURE := preload("res://assets/icons/inventory.png")
const CORRIDOR_TEXTURE := preload("res://assets/icons/corridor.png")
const DANMAKU_ITEM_SIZE := Vector2(520, 60)
const DANMAKU_GAP := 16.0
const DANMAKU_STEP_TIME := 1.45
const DANMAKU_VISIBLE_ROWS := 4
const DANMAKU_TEXTURES: Array[Texture2D] = [
	preload("res://assets/icons/danmaku_1.png"),
	preload("res://assets/icons/danmaku_2.png"),
	preload("res://assets/icons/danmaku_3.png"),
	preload("res://assets/icons/danmaku_4.png"),
	preload("res://assets/icons/danmaku_5.png"),
	preload("res://assets/icons/danmaku_6.png"),
	preload("res://assets/icons/danmaku_7.png"),
	preload("res://assets/icons/danmaku_8.png"),
	preload("res://assets/icons/danmaku_9.png"),
	preload("res://assets/icons/danmaku_10.png"),
	preload("res://assets/icons/danmaku_11.png"),
	preload("res://assets/icons/danmaku_12.png"),
	preload("res://assets/icons/danmaku_13.png"),
]

var panel_layer: CanvasLayer
var bgm_player: AudioStreamPlayer
var danmaku_layer: Control
var danmaku_timer := 0.0
var danmaku_rng := RandomNumberGenerator.new()


func _ready() -> void:
	panel_layer = CanvasLayer.new()
	add_child(panel_layer)
	danmaku_rng.randomize()
	_play_bgm()
	_build_layout()


func _process(delta: float) -> void:
	danmaku_timer -= delta
	if danmaku_timer <= 0.0:
		_spawn_danmaku()
		danmaku_timer = DANMAKU_STEP_TIME


func _build_layout() -> void:
	var root := UiFactory.make_root()
	add_child(root)

	var background := TextureRect.new()
	background.texture = BACKGROUND_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(background)

	_build_player_info(root)
	_build_left_buttons(root)
	_build_right_buttons(root)
	_build_corridor_button(root)
	_build_danmaku(root)


func _build_player_info(root: Control) -> void:
	var panel := TextureRect.new()
	panel.texture = PLAYER_INFO_TEXTURE
	panel.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	panel.stretch_mode = TextureRect.STRETCH_SCALE
	panel.set_anchors_preset(Control.PRESET_TOP_LEFT)
	panel.offset_left = 138
	panel.offset_top = 72
	panel.offset_right = 697
	panel.offset_bottom = 212
	root.add_child(panel)

	var avatar := TextureRect.new()
	avatar.texture = _player_avatar_texture()
	avatar.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	avatar.stretch_mode = TextureRect.STRETCH_SCALE
	avatar.set_anchors_preset(Control.PRESET_TOP_LEFT)
	avatar.offset_left = 148
	avatar.offset_top = 81
	avatar.offset_right = 269
	avatar.offset_bottom = 202
	root.add_child(avatar)

	var name_label := Label.new()
	name_label.text = GameState.player_name
	name_label.add_theme_font_override("font", TITLE_FONT)
	name_label.add_theme_font_size_override("font_size", 30)
	name_label.add_theme_color_override("font_color", Color.WHITE)
	name_label.set_anchors_preset(Control.PRESET_TOP_LEFT)
	name_label.offset_left = 305
	name_label.offset_top = 96
	name_label.offset_right = 555
	name_label.offset_bottom = 138
	root.add_child(name_label)

	var exp := Label.new()
	exp.text = "500/1000"
	exp.add_theme_font_override("font", MAIN_FONT)
	exp.add_theme_font_size_override("font_size", 24)
	exp.add_theme_color_override("font_color", Color(1.0, 0.31, 0.10))
	exp.set_anchors_preset(Control.PRESET_TOP_LEFT)
	exp.offset_left = 535
	exp.offset_top = 156
	exp.offset_right = 660
	exp.offset_bottom = 188
	root.add_child(exp)


func _player_avatar_texture() -> Texture2D:
	if GameState.player_gender == "male":
		return MALE_AVATAR_TEXTURE
	if GameState.player_gender == "female":
		return FEMALE_AVATAR_TEXTURE
	return DEFAULT_AVATAR_TEXTURE


func _build_left_buttons(root: Control) -> void:
	root.add_child(_make_texture_button(RANKING_TEXTURE, Vector2(138, 248), Vector2(220, 79), _unavailable))
	root.add_child(_make_texture_button(ACHIEVEMENT_TEXTURE, Vector2(378, 248), Vector2(199, 79), func(): _show_panel("\u6210\u5c31", "AchievementPanel")))


func _build_right_buttons(root: Control) -> void:
	root.add_child(_make_texture_button(FRIENDS_TEXTURE, Vector2(1985, 74), Vector2(237, 79), _unavailable))
	root.add_child(_make_side_icon(NOTICE_TEXTURE, Vector2(2300, 70), Vector2(95, 125), _unavailable))
	root.add_child(_make_side_icon(GACHA_TEXTURE, Vector2(2298, 210), Vector2(100, 127), _unavailable))
	root.add_child(_make_side_icon(CHECKIN_TEXTURE, Vector2(2298, 352), Vector2(98, 122), _unavailable))
	root.add_child(_make_side_icon(NPC_ARCHIVE_TEXTURE, Vector2(2298, 496), Vector2(98, 124), func(): _show_panel("NPC\u6863\u6848", "NpcArchivePanel")))
	root.add_child(_make_side_icon(INVENTORY_TEXTURE, Vector2(2298, 640), Vector2(99, 124), func(): _show_panel("\u80cc\u5305", "InventoryPanel")))


func _build_corridor_button(root: Control) -> void:
	var button := _make_texture_button(CORRIDOR_TEXTURE, Vector2(2004, 850), Vector2(372, 252), Callable(SceneRouter, "go_corridor"))
	root.add_child(button)


func _build_danmaku(root: Control) -> void:
	danmaku_layer = Control.new()
	danmaku_layer.set_anchors_preset(Control.PRESET_TOP_LEFT)
	danmaku_layer.offset_left = 138
	danmaku_layer.offset_top = 765
	danmaku_layer.offset_right = 705
	danmaku_layer.offset_bottom = 1068
	danmaku_layer.clip_contents = true
	root.add_child(danmaku_layer)
	for i in range(DANMAKU_VISIBLE_ROWS):
		_spawn_danmaku(float(i) * (DANMAKU_ITEM_SIZE.y + DANMAKU_GAP))


func _make_texture_button(texture: Texture2D, position: Vector2, size: Vector2, callback: Callable) -> TextureButton:
	var button := TextureButton.new()
	button.texture_normal = texture
	button.texture_hover = texture
	button.texture_pressed = texture
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.position = position
	button.size = size
	button.pressed.connect(callback)
	return button


func _make_side_icon(texture: Texture2D, position: Vector2, size: Vector2, callback: Callable) -> TextureButton:
	return _make_texture_button(texture, position, size, callback)


func _spawn_danmaku(start_offset: float = 0.0) -> void:
	if danmaku_layer == null:
		return
	var item := TextureRect.new()
	item.texture = DANMAKU_TEXTURES[danmaku_rng.randi_range(0, DANMAKU_TEXTURES.size() - 1)]
	item.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	item.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	item.mouse_filter = Control.MOUSE_FILTER_IGNORE
	item.position = Vector2(0, float(DANMAKU_VISIBLE_ROWS) * (DANMAKU_ITEM_SIZE.y + DANMAKU_GAP) + start_offset)
	item.size = DANMAKU_ITEM_SIZE
	danmaku_layer.add_child(item)
	var tween := create_tween()
	var travel := float(DANMAKU_VISIBLE_ROWS + 1) * (DANMAKU_ITEM_SIZE.y + DANMAKU_GAP)
	tween.tween_property(item, "position:y", item.position.y - travel, DANMAKU_STEP_TIME * float(DANMAKU_VISIBLE_ROWS + 1))
	tween.finished.connect(item.queue_free)


func _unavailable() -> void:
	UiFactory.show_message(self, "\u6682\u672a\u5f00\u653e", "\u8be5\u529f\u80fd\u6682\u672a\u5f00\u653e\u3002")


func _show_panel(panel_title: String, panel_type: String) -> void:
	var panel: PlaceholderPanel = preload("res://scenes/common/PlaceholderPanel.tscn").instantiate()
	panel.setup(panel_title, panel_type)
	panel_layer.add_child(panel)


func _play_bgm() -> void:
	bgm_player = AudioStreamPlayer.new()
	var stream: AudioStream = LOBBY_BGM.duplicate()
	if stream is AudioStreamMP3:
		stream.loop = true
	bgm_player.stream = stream
	bgm_player.volume_db = -10.0
	add_child(bgm_player)
	bgm_player.play()
