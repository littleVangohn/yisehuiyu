extends Control

const TITLE_TEXTURE := preload("res://assets/images/title.png")
const MAIN_FONT := preload("res://assets/fonts/main.OTF")
const LOADING_BGM := preload("res://assets/audio/lobby_bgm.mp3")
const TARGET_LOADING_SECONDS := 2.4
const LOADING_TEXT_TEXTURES: Array[Texture2D] = [
	preload("res://assets/icons/loading_text_1.png"),
	preload("res://assets/icons/loading_text_2.png"),
	preload("res://assets/icons/loading_text_3.png"),
]

var progress := 0.0
var progress_track: ColorRect
var progress_fill: ColorRect
var progress_label: Label
var bgm_player: AudioStreamPlayer


func _ready() -> void:
	_build_layout()
	_play_bgm()


func _process(delta: float) -> void:
	progress = min(progress + delta * (100.0 / TARGET_LOADING_SECONDS), 100.0)
	_update_progress_bar()
	progress_label.text = "%d%%" % int(progress)

	if progress >= 100.0:
		set_process(false)
		var target: String = SceneRouter.loading_target_scene
		if target == "":
			target = SceneRouter.LOBBY
		SceneRouter.loading_target_scene = ""
		SceneRouter.go_to(target)


func _build_layout() -> void:
	var root := UiFactory.make_root()
	add_child(root)

	var background := ColorRect.new()
	background.color = Color.BLACK
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(background)

	var title := TextureRect.new()
	title.texture = TITLE_TEXTURE
	title.material = _make_white_title_material()
	title.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	title.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title.set_anchors_preset(Control.PRESET_TOP_LEFT)
	title.offset_left = 140
	title.offset_top = 585
	title.offset_right = 520
	title.offset_bottom = 760
	root.add_child(title)

	var divider := HBoxContainer.new()
	divider.set_anchors_preset(Control.PRESET_TOP_LEFT)
	divider.offset_left = 140
	divider.offset_top = 803
	divider.offset_right = 770
	divider.offset_bottom = 808
	root.add_child(divider)
	divider.add_child(_make_line(92))
	var dot := Label.new()
	dot.text = "\u00b7"
	dot.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dot.add_theme_font_override("font", MAIN_FONT)
	dot.add_theme_font_size_override("font_size", 26)
	dot.add_theme_color_override("font_color", Color.WHITE)
	divider.add_child(dot)
	divider.add_child(_make_line(500))

	var loading_text := TextureRect.new()
	loading_text.texture = LOADING_TEXT_TEXTURES.pick_random()
	loading_text.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	loading_text.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	loading_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	loading_text.set_anchors_preset(Control.PRESET_TOP_LEFT)
	loading_text.offset_left = 142
	loading_text.offset_top = 835
	loading_text.offset_right = 650
	loading_text.offset_bottom = 958
	root.add_child(loading_text)

	var status := Label.new()
	status.text = "\u2022   \u73a9\u5bb6\u5df2\u5c31\u7eea\uff0c\u6b63\u5728\u8f7d\u5165\u4e16\u754c\u526f\u672c ......"
	status.add_theme_font_override("font", MAIN_FONT)
	status.add_theme_font_size_override("font_size", 30)
	status.add_theme_color_override("font_color", Color.WHITE)
	status.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	status.offset_left = 140
	status.offset_top = -108
	status.offset_right = 820
	status.offset_bottom = -56
	root.add_child(status)

	_add_progress_bar(root)

	progress_label = Label.new()
	progress_label.text = "0%"
	progress_label.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	progress_label.offset_left = -190
	progress_label.offset_top = -102
	progress_label.offset_right = -120
	progress_label.offset_bottom = -52
	progress_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	progress_label.add_theme_font_override("font", MAIN_FONT)
	progress_label.add_theme_font_size_override("font_size", 30)
	progress_label.add_theme_color_override("font_color", Color.WHITE)
	root.add_child(progress_label)


func _add_progress_bar(root: Control) -> void:
	progress_track = ColorRect.new()
	progress_track.color = Color(0.35, 0.35, 0.35, 0.75)
	progress_track.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	progress_track.offset_left = 140
	progress_track.offset_top = -154
	progress_track.offset_right = -166
	progress_track.offset_bottom = -144
	progress_track.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(progress_track)

	progress_fill = ColorRect.new()
	progress_fill.color = Color.WHITE
	progress_fill.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	progress_fill.offset_left = 140
	progress_fill.offset_top = -154
	progress_fill.offset_right = 140
	progress_fill.offset_bottom = -144
	progress_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(progress_fill)

	call_deferred("_update_progress_bar")


func _update_progress_bar() -> void:
	if progress_track == null or progress_fill == null:
		return
	var track_width: float = max(progress_track.size.x, 0.0)
	progress_fill.offset_right = progress_fill.offset_left + track_width * (progress / 100.0)


func _make_line(width: float) -> ColorRect:
	var line := ColorRect.new()
	line.color = Color(0.85, 0.85, 0.85)
	line.custom_minimum_size = Vector2(width, 2)
	line.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return line


func _make_white_title_material() -> ShaderMaterial:
	var shader := Shader.new()
	shader.code = """
shader_type canvas_item;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float darkness = 1.0 - max(max(tex.r, tex.g), tex.b);
	float alpha = max(tex.a * darkness, 0.0);
	COLOR = vec4(1.0, 1.0, 1.0, alpha);
}
"""
	var material := ShaderMaterial.new()
	material.shader = shader
	return material


func _play_bgm() -> void:
	bgm_player = AudioStreamPlayer.new()
	var stream: AudioStream = LOADING_BGM.duplicate()
	if stream is AudioStreamMP3:
		stream.loop = true
	bgm_player.stream = stream
	bgm_player.volume_db = -10.0
	add_child(bgm_player)
	bgm_player.play()
