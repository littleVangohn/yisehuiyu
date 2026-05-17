extends Control

const CORRIDOR_BGM := preload("res://assets/audio/corridor_bgm.mp3")
const CORRIDOR_BACKGROUND := preload("res://assets/images/corridor_background.png")
const CHAPTER_SELECTED_TEXTURE := preload("res://assets/images/chapter_selected_page.png")
const BACK_LOBBY_TEXTURE := preload("res://assets/icons/back_lobby.png")
const ACHIEVEMENT_TEXTURE := preload("res://assets/icons/achievement1.png")
const SAVE_TEXTURE := preload("res://assets/icons/save.png")
const CHAPTER_LIST_TEXTURE := preload("res://assets/icons/chapter_list.png")
const CHAPTER_INTRO_FRAME_TEXTURE := preload("res://assets/icons/chapter_intro_frame_selected.png")
const CHAPTER_CODE_TEXTURE := preload("res://assets/icons/dungeon_code_001.png")
const CHAPTER_REWARD_TEXTURE := preload("res://assets/icons/dungeon_rewards.png")
const START_JOURNEY_TEXTURE := preload("res://assets/icons/start_journey.png")

const DESIGN_SIZE := Vector2(2532, 1170)
const CHAPTER_LIST_POSITION := Vector2(275, 100)
const CHAPTER_LIST_SIZE := Vector2(2249, 927)
const INTRO_PANEL_POSITION := Vector2(1022, 0)
const INTRO_PANEL_SIZE := Vector2(1457, 1169)
const CHAPTER_CODE_POSITION := Vector2(1435, 120)
const CHAPTER_CODE_SIZE := Vector2(822, 524)
const CHAPTER_REWARD_POSITION := Vector2(1315, 690)
const CHAPTER_REWARD_SIZE := Vector2(536, 281)
const START_BUTTON_POSITION := Vector2(1903, 842)
const START_BUTTON_SIZE := Vector2(372, 252)
const INTRO_FADE_SECONDS := 0.55

var bgm_player: AudioStreamPlayer
var chapter_list: TextureRect
var intro_layer: Control
var top_nav_layer: Control


func _ready() -> void:
	_play_bgm()
	_build_layout()


func _build_layout() -> void:
	var root := UiFactory.make_root()
	add_child(root)

	var background := TextureRect.new()
	background.texture = CORRIDOR_BACKGROUND
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(background)

	chapter_list = TextureRect.new()
	chapter_list.texture = CHAPTER_LIST_TEXTURE
	chapter_list.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	chapter_list.stretch_mode = TextureRect.STRETCH_SCALE
	chapter_list.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chapter_list.position = CHAPTER_LIST_POSITION
	chapter_list.size = CHAPTER_LIST_SIZE
	root.add_child(chapter_list)

	top_nav_layer = Control.new()
	top_nav_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	top_nav_layer.mouse_filter = Control.MOUSE_FILTER_PASS
	root.add_child(top_nav_layer)
	_build_left_nav(top_nav_layer)
	root.add_child(_make_hotspot(Vector2(230, 115), Vector2(820, 870), _show_chapter_intro))


func _show_chapter_intro() -> void:
	if intro_layer != null:
		intro_layer.move_to_front()
		top_nav_layer.move_to_front()
		return

	chapter_list.visible = false

	intro_layer = Control.new()
	intro_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	intro_layer.mouse_filter = Control.MOUSE_FILTER_PASS
	add_child(intro_layer)

	var selected_page := TextureRect.new()
	selected_page.texture = CHAPTER_SELECTED_TEXTURE
	selected_page.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	selected_page.stretch_mode = TextureRect.STRETCH_SCALE
	selected_page.set_anchors_preset(Control.PRESET_FULL_RECT)
	selected_page.mouse_filter = Control.MOUSE_FILTER_IGNORE
	intro_layer.add_child(selected_page)

	var panel := TextureRect.new()
	panel.texture = CHAPTER_INTRO_FRAME_TEXTURE
	panel.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	panel.stretch_mode = TextureRect.STRETCH_SCALE
	panel.position = INTRO_PANEL_POSITION
	panel.size = INTRO_PANEL_SIZE
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	intro_layer.add_child(panel)

	var chapter_code := _make_intro_texture(CHAPTER_CODE_TEXTURE, CHAPTER_CODE_POSITION, CHAPTER_CODE_SIZE)
	intro_layer.add_child(chapter_code)
	_fade_in(chapter_code, 0.0)

	var reward := _make_intro_texture(CHAPTER_REWARD_TEXTURE, CHAPTER_REWARD_POSITION, CHAPTER_REWARD_SIZE)
	intro_layer.add_child(reward)
	_fade_in(reward, 0.12)

	var start_button := _make_texture_button(START_JOURNEY_TEXTURE, START_BUTTON_POSITION, START_BUTTON_SIZE, Callable(SceneRouter, "go_dungeon_with_loading"))
	intro_layer.add_child(start_button)
	top_nav_layer.move_to_front()


func _build_left_nav(parent: Control) -> void:
	parent.add_child(_make_texture_button(BACK_LOBBY_TEXTURE, Vector2(132, 78), Vector2(84, 84), Callable(SceneRouter, "go_lobby")))
	parent.add_child(_make_texture_button(ACHIEVEMENT_TEXTURE, Vector2(136, 842), Vector2(96, 132), _show_achievement))
	parent.add_child(_make_texture_button(SAVE_TEXTURE, Vector2(136, 994), Vector2(104, 126), _show_save))


func _make_hotspot(position: Vector2, size: Vector2, callback: Callable) -> Button:
	var button := Button.new()
	button.text = ""
	button.flat = true
	button.focus_mode = Control.FOCUS_NONE
	button.position = position
	button.size = size
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.self_modulate = Color(1, 1, 1, 0)
	button.pressed.connect(func():
		UiFactory.play_click(button)
		callback.call()
	)
	return button


func _make_texture_button(texture: Texture2D, position: Vector2, size: Vector2, callback: Callable) -> TextureButton:
	var button := TextureButton.new()
	button.texture_normal = texture
	button.texture_hover = texture
	button.texture_pressed = texture
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.position = position
	button.size = size
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.pressed.connect(func():
		UiFactory.play_click(button)
		callback.call()
	)
	return button


func _make_intro_texture(texture: Texture2D, position: Vector2, size: Vector2) -> TextureRect:
	var rect := TextureRect.new()
	rect.texture = texture
	rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	rect.stretch_mode = TextureRect.STRETCH_SCALE
	rect.position = position
	rect.size = size
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return rect


func _fade_in(target: CanvasItem, delay: float = 0.0) -> void:
	target.modulate.a = 0.0
	var tween := create_tween()
	if delay > 0.0:
		tween.tween_interval(delay)
	tween.tween_property(target, "modulate:a", 1.0, INTRO_FADE_SECONDS)


func _show_achievement() -> void:
	UiFactory.show_message(self, "Achievement", "This feature is not open yet.")


func _show_save() -> void:
	UiFactory.show_message(self, "Archive", "This feature is not open yet.")


func _play_bgm() -> void:
	bgm_player = AudioStreamPlayer.new()
	var stream: AudioStream = CORRIDOR_BGM.duplicate()
	if stream is AudioStreamMP3:
		stream.loop = true
	bgm_player.stream = stream
	bgm_player.volume_db = -10.0
	add_child(bgm_player)
	bgm_player.play()
