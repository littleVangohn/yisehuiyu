extends Control

const LOGIN_PAGE_TEXTURE := preload("res://assets/images/\u767b\u5f55\u9875.png")
const LOGIN_BGM := preload("res://assets/audio/login_bgm.mp3")

var bgm_player: AudioStreamPlayer
var account_choice_dialog: ConfirmationDialog
var name_dialog: ConfirmationDialog


func _ready() -> void:
	_build_layout()
	_play_bgm()


func _build_layout() -> void:
	var root := UiFactory.make_root()
	add_child(root)

	var background := TextureRect.new()
	background.texture = LOGIN_PAGE_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(background)

	var click_area := Button.new()
	click_area.flat = true
	click_area.focus_mode = Control.FOCUS_NONE
	click_area.set_anchors_preset(Control.PRESET_FULL_RECT)
	click_area.pressed.connect(_show_account_choice)
	root.add_child(click_area)


func _play_bgm() -> void:
	bgm_player = AudioStreamPlayer.new()
	var stream: AudioStream = LOGIN_BGM.duplicate()
	if stream is AudioStreamMP3:
		stream.loop = true
	bgm_player.stream = stream
	bgm_player.volume_db = -8.0
	add_child(bgm_player)
	bgm_player.play()


func _show_account_choice() -> void:
	if account_choice_dialog != null and is_instance_valid(account_choice_dialog):
		account_choice_dialog.popup_centered(Vector2i(420, 180))
		return

	account_choice_dialog = ConfirmationDialog.new()
	account_choice_dialog.title = "\u9009\u62e9\u8d26\u53f7\u6d41\u7a0b"
	account_choice_dialog.dialog_text = "\u8bf7\u9009\u62e9\u672c\u6b21\u6d4b\u8bd5\u8981\u8d70\u7684\u6d41\u7a0b\u3002"
	account_choice_dialog.ok_button_text = "\u8001\u73a9\u5bb6"
	account_choice_dialog.cancel_button_text = "\u65b0\u8d26\u53f7"
	add_child(account_choice_dialog)
	account_choice_dialog.confirmed.connect(func():
		_free_account_choice_dialog()
		_start_old_player()
	)
	account_choice_dialog.canceled.connect(func():
		_free_account_choice_dialog()
		call_deferred("_start_new_account")
	)
	account_choice_dialog.close_requested.connect(_free_account_choice_dialog)
	account_choice_dialog.popup_centered(Vector2i(420, 180))


func _start_old_player() -> void:
	GameState.start_as_old_player()
	SceneRouter.go_lobby()


func _start_new_account() -> void:
	GameState.start_as_new_account()
	_show_name_dialog()


func _show_name_dialog() -> void:
	if name_dialog != null and is_instance_valid(name_dialog):
		name_dialog.popup_centered(Vector2i(520, 180))
		return

	name_dialog = ConfirmationDialog.new()
	name_dialog.title = "\u521b\u5efa\u73a9\u5bb6"
	name_dialog.ok_button_text = "\u786e\u8ba4"
	name_dialog.cancel_button_text = "\u7a0d\u540e"
	add_child(name_dialog)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	name_dialog.add_child(row)

	var input := LineEdit.new()
	input.placeholder_text = "\u8bf7\u8f93\u5165\u4f60\u7684\u540d\u5b57"
	input.custom_minimum_size = Vector2(300, 44)
	row.add_child(input)

	var gender := OptionButton.new()
	gender.custom_minimum_size = Vector2(120, 44)
	gender.add_item("\u7537")
	gender.add_item("\u5973")
	row.add_child(gender)

	name_dialog.confirmed.connect(func():
		GameState.set_player_name(input.text)
		GameState.set_player_gender("male" if gender.selected == 0 else "female")
		_free_name_dialog()
		SceneRouter.go_lobby()
	)
	name_dialog.canceled.connect(func():
		GameState.set_player_name("")
		GameState.set_player_gender("")
		_free_name_dialog()
		SceneRouter.go_lobby()
	)
	name_dialog.close_requested.connect(_free_name_dialog)
	name_dialog.popup_centered(Vector2i(520, 180))


func _free_account_choice_dialog() -> void:
	if account_choice_dialog == null or not is_instance_valid(account_choice_dialog):
		account_choice_dialog = null
		return
	account_choice_dialog.hide()
	account_choice_dialog.queue_free()
	account_choice_dialog = null


func _free_name_dialog() -> void:
	if name_dialog == null or not is_instance_valid(name_dialog):
		name_dialog = null
		return
	name_dialog.hide()
	name_dialog.queue_free()
	name_dialog = null
