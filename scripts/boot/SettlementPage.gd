extends RefCounted

const BACKGROUND_TEXTURE := preload("res://assets/images/结算页.png")
const FRAME_TEXTURE := preload("res://assets/icons/结束框.png")
const RETURN_HINT_TEXTURE := preload("res://assets/icons/点击任意位置回到大厅.png")
const DASHSCOPE_CONFIG_PATH := "C:/Users/ty/Desktop/cat_final/core/water_recommender.py"
const FALLBACK_EVALUATION := "ai评价：洞察危险真相"

var owner: Control
var main_font: Font
var scene_root: Control
var evaluation_label: Label
var request: HTTPRequest
var home_callback: Callable
var auto_finish_started := false


func show(parent: Control, font: Font, summary: Dictionary, return_home: Callable) -> void:
	owner = parent
	main_font = font
	home_callback = return_home
	auto_finish_started = false
	_build_scene()
	_request_evaluation(summary)


func _build_scene() -> void:
	scene_root = Control.new()
	scene_root.modulate.a = 0.0
	scene_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	scene_root.mouse_filter = Control.MOUSE_FILTER_STOP
	scene_root.gui_input.connect(_on_scene_input)
	owner.add_child(scene_root)

	var background := TextureRect.new()
	background.texture = BACKGROUND_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(background)

	var frame := TextureRect.new()
	frame.texture = FRAME_TEXTURE
	frame.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	frame.stretch_mode = TextureRect.STRETCH_SCALE
	frame.position = _design_to_viewport(Vector2(441, 330))
	frame.size = _design_size_to_viewport(Vector2(1650, 529))
	frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(frame)

	evaluation_label = Label.new()
	evaluation_label.text = "ai评价：生成中..."
	evaluation_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	evaluation_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	evaluation_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	evaluation_label.add_theme_font_override("font", main_font)
	evaluation_label.add_theme_font_size_override("font_size", 38)
	evaluation_label.add_theme_color_override("font_color", Color.WHITE)
	evaluation_label.position = _design_to_viewport(Vector2(820, 534))
	evaluation_label.size = _design_size_to_viewport(Vector2(1030, 96))
	evaluation_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(evaluation_label)

	var return_hint := TextureRect.new()
	return_hint.texture = RETURN_HINT_TEXTURE
	return_hint.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	return_hint.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	return_hint.position = _design_to_viewport(Vector2(1032, 867))
	return_hint.size = _design_size_to_viewport(Vector2(469, 35))
	return_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(return_hint)

	var tween := scene_root.create_tween()
	tween.tween_property(scene_root, "modulate:a", 1.0, 0.8)
	tween.tween_callback(func():
		var timer := owner.get_tree().create_timer(2.0)
		timer.timeout.connect(_play_finish)
	)


func _request_evaluation(summary: Dictionary) -> void:
	if int(summary.get("final_choice", 0)) == 1:
		_apply_evaluation("ai评价：全盘皆输")
		return

	var api_key := _get_dashscope_api_key()
	if api_key.is_empty():
		_apply_evaluation(_make_fallback_evaluation(summary))
		return

	request = HTTPRequest.new()
	owner.add_child(request)
	request.request_completed.connect(_on_evaluation_completed.bind(summary))

	var prompt := "你是悬疑游戏结算评价系统。根据数据给玩家一句不超过20字的中文评价，必须以“ai评价：”开头，不要解释。\n数据：医生好感度=%s；背包道具数=%s；病房线索=%s/%s；玩家最终选项=%s；自定义追问=%s。" % [
		summary.get("doctor_favor", 100),
		summary.get("inventory_count", 0),
		summary.get("ward_clues_collected", 0),
		summary.get("ward_clues_total", 0),
		summary.get("final_choice", "未知"),
		summary.get("custom_question_used", false),
	]
	var payload := {
		"model": OS.get_environment("DASHSCOPE_MODEL") if OS.get_environment("DASHSCOPE_MODEL") != "" else "qwen-turbo",
		"input": {"prompt": prompt},
		"parameters": {"temperature": 0.7, "max_tokens": 40},
	}
	var headers := [
		"Authorization: Bearer %s" % api_key,
		"Content-Type: application/json",
	]
	var err := request.request("https://dashscope.aliyuncs.com/api/v1/services/aigc/text-generation/generation", headers, HTTPClient.METHOD_POST, JSON.stringify(payload))
	if err != OK:
		_apply_evaluation(_make_fallback_evaluation(summary))


func _on_evaluation_completed(_result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray, summary: Dictionary) -> void:
	var text := _make_fallback_evaluation(summary)
	if response_code >= 200 and response_code < 300:
		var parsed = JSON.parse_string(body.get_string_from_utf8())
		if parsed is Dictionary:
			var output = parsed.get("output", {})
			if output is Dictionary:
				text = String(output.get("text", text)).strip_edges()
	_apply_evaluation(_normalize_evaluation(text))
	if request != null and is_instance_valid(request):
		request.queue_free()
	request = null


func _apply_evaluation(text: String) -> void:
	evaluation_label.text = _normalize_evaluation(text)


func _normalize_evaluation(text: String) -> String:
	var value := text.strip_edges().replace("\n", "")
	if value.is_empty():
		value = FALLBACK_EVALUATION
	if not value.begins_with("ai评价："):
		value = "ai评价：" + value
	if value.length() > 26:
		value = value.substr(0, 26)
	return value


func _make_fallback_evaluation(summary: Dictionary) -> String:
	var collected := int(summary.get("ward_clues_collected", 0))
	var total := maxi(1, int(summary.get("ward_clues_total", 1)))
	var favor := int(summary.get("doctor_favor", 100))
	if collected >= total and favor >= 90:
		return "ai评价：冷静窥见真相"
	if collected >= total:
		return "ai评价：线索拼合成刃"
	if favor < 80:
		return "ai评价：锋芒逼近危险"
	return FALLBACK_EVALUATION


func _on_scene_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and (event as InputEventMouseButton).pressed:
		_play_finish()


func _play_finish() -> void:
	if auto_finish_started:
		return
	auto_finish_started = true
	if scene_root != null and is_instance_valid(scene_root):
		scene_root.queue_free()
	if home_callback.is_valid():
		home_callback.call()


func _get_dashscope_api_key() -> String:
	var env_key := OS.get_environment("DASHSCOPE_API_KEY")
	if not env_key.is_empty():
		return env_key
	if not FileAccess.file_exists(DASHSCOPE_CONFIG_PATH):
		return ""
	var file := FileAccess.open(DASHSCOPE_CONFIG_PATH, FileAccess.READ)
	if file == null:
		return ""
	var text := file.get_as_text()
	var regex := RegEx.new()
	if regex.compile("DASHSCOPE_API_KEY\\s*=\\s*os\\.getenv\\([^,]+,\\s*\"([^\"]+)\"\\)") != OK:
		return ""
	var result := regex.search(text)
	if result == null:
		return ""
	return result.get_string(1)


func _design_to_viewport(position: Vector2) -> Vector2:
	return position * _get_design_scale()


func _design_size_to_viewport(size: Vector2) -> Vector2:
	return size * _get_design_scale()


func _get_design_scale() -> Vector2:
	return owner.get_viewport_rect().size / Vector2(2532, 1170)
