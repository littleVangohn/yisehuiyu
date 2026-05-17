extends Control

const TITLE_TEXTURE := preload("res://assets/images/title.png")
const MAIN_FONT := preload("res://assets/fonts/main.OTF")
const LOADING_TEXT_TEXTURES: Array[Texture2D] = [
	preload("res://assets/icons/loading_text_1.png"),
	preload("res://assets/icons/loading_text_2.png"),
	preload("res://assets/icons/loading_text_3.png"),
]
const SAVE_FRAME_DIR := "res://assets/videos/save_frames"
const MAOCATCH_FRAME_DIR := "res://assets/videos/maocatch_frames"
const SAVE_FRAME_RATE := 60.0
const MAOCATCH_FRAME_RATE := 30.0
const BATCH_SIZE := 8

var frame_dir := ""
var frame_rate := 30.0
var progress_track: ColorRect
var progress_fill: ColorRect
var progress_label: Label


func _ready() -> void:
	_build_layout()
	_prepare_intro_frames()
	set_process(true)


func _process(_delta: float) -> void:
	if Chapter2Preload.load_some(BATCH_SIZE):
		_finish_loading()
		return
	_update_progress()


func _prepare_intro_frames() -> void:
	SaveManager.load_game()
	var has_cat := GameState.has_item(GameState.CAT_REWARD_ITEM_ID) or GameState.has_item(GameState.LEGACY_CAT_ITEM_ID)
	frame_dir = SAVE_FRAME_DIR if has_cat else MAOCATCH_FRAME_DIR
	frame_rate = SAVE_FRAME_RATE if has_cat else MAOCATCH_FRAME_RATE
	Chapter2Preload.begin_intro_preload(frame_dir, frame_rate, "cat_intro")


func _finish_loading() -> void:
	set_process(false)
	if not Chapter2Preload.has_intro_frames():
		SceneRouter.go_chapter2_boot()
		return
	SceneRouter.go_chapter2_boot()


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
	status.text = "•   即将进入后续章节，正在载入影像 ......"
	status.add_theme_font_override("font", MAIN_FONT)
	status.add_theme_font_size_override("font_size", 30)
	status.add_theme_color_override("font_color", Color.WHITE)
	status.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	status.offset_left = 140
	status.offset_top = -108
	status.offset_right = 920
	status.offset_bottom = -56
	root.add_child(status)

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


func _update_progress() -> void:
	var progress := Chapter2Preload.get_progress()
	progress_label.text = "%d%%" % int(progress)
	var track_width: float = max(progress_track.size.x, 0.0)
	progress_fill.offset_right = progress_fill.offset_left + track_width * progress / 100.0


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
