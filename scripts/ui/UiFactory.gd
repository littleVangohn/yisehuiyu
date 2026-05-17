extends RefCounted
class_name UiFactory

const MAIN_FONT := preload("res://assets/fonts/main.OTF")
const TITLE_FONT := preload("res://assets/fonts/title.otf")
const BUTTON_CLICK_PATH := "res://assets/audio/button_click.mp3"


static func make_root() -> Control:
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	return root


static func make_page(title: String, subtitle: String = "") -> VBoxContainer:
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_FULL_RECT)
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 18)

	var title_label := Label.new()
	title_label.text = title
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title_label.add_theme_font_override("font", TITLE_FONT)
	title_label.add_theme_font_size_override("font_size", 34)
	box.add_child(title_label)

	if subtitle != "":
		var subtitle_label := Label.new()
		subtitle_label.text = subtitle
		subtitle_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		subtitle_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		subtitle_label.add_theme_font_override("font", MAIN_FONT)
		subtitle_label.add_theme_font_size_override("font_size", 18)
		box.add_child(subtitle_label)

	return box


static func make_button(text: String, pressed_callback: Callable, disabled: bool = false) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(220, 44)
	button.disabled = disabled
	if not disabled:
		button.pressed.connect(func():
			play_click(button)
			pressed_callback.call()
		)
	return button


static func show_message(parent: Node, title: String, message: String) -> void:
	var dialog := AcceptDialog.new()
	dialog.title = title
	dialog.dialog_text = message
	parent.add_child(dialog)
	dialog.popup_centered(Vector2i(420, 180))


static func apply_main_font(label: Label, font_size: int = 28) -> void:
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", font_size)


static func play_click(owner: Node) -> void:
	if owner == null:
		return
	var stream: AudioStream = load(BUTTON_CLICK_PATH) as AudioStream
	if stream == null:
		return
	var player := AudioStreamPlayer.new()
	player.stream = stream
	owner.add_child(player)
	player.finished.connect(player.queue_free)
	player.play()
