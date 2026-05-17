extends RefCounted

const PLAYER_LINE := "那些记录，已经足够把你和案发当天连在一起了。"
const OPTIONS: Array[String] = [
	"卧槽大哥你案发当天干啥了",
	"...我想知道你怎么做到的，即使送药机器人不会留下记录，你如何确保吴峰坠下高楼彻底死透？",
	"自行输入",
]
const OPTION_ONE_REPLY := "...你想死吗"
const OPTION_TWO_REPLIES: Array[String] = [
	"你都知道了？告诉你也无妨...我用了冰块。",
	"随着智能送药机器人进入他的病房后，我利用满地的医疗设备电缆，一头拴住一块冰块，另一头轻轻拴在已经因注射过量胰岛素死去的吴峰尸体上。",
	"我将他的尸体搬到窗口，平衡了尸体与冰块的重量，确保能在冰块融化后，吴峰能够直直从敞开的窗户坠落。",
]
const AI_FALLBACK_REPLY := "你的语气让我很难相信你只是好奇。送药机器人、断网、本地指令，这些词你最好少提。至于窗户和冰块，我没有义务替你拼完整。"
const AI_CONTEXT := "你扮演悬疑游戏中的医生NPC。医生暗恋程晓，策划杀死吴峰并伪装坠楼。完整真相：医生利用智能医疗系统断网后安全协议失效，篡改送药机器人本地指令，导致吴峰被过量注射胰岛素死亡；然后用医疗设备电缆、冰块、尸体重量和敞开窗户制造延迟坠楼。根据玩家态度判断是否告知全部真相：若玩家强硬、掌握证据、冷静推理，可以透露较多；若冒犯、试探、轻浮，只透露碎片并威胁或回避。"
const DASHSCOPE_CONFIG_PATH := "C:/Users/ty/Desktop/cat_final/core/water_recommender.py"

var owner: Control
var main_font: Font
var background_texture: Texture2D
var doctor_texture: Texture2D
var dialog_box_texture: Texture2D
var option_texture: Texture2D
var custom_option_texture: Texture2D
var next_texture: Texture2D
var wumingfen_stream: AudioStream
var end_bgm_stream: AudioStream
var scene_root: Control
var options_container: Control
var speaker_label: Label
var dialogue_label: Label
var next_button: TextureButton
var pages: Array[String] = []
var page_index := 0
var selected_option := -1
var request: HTTPRequest
var input_layer: CanvasLayer
var one_shot_bgm: AudioStreamPlayer
var end_bgm_player: AudioStreamPlayer
var end_bgm_scheduled := false
var finished := false
var finish_callback: Callable
var design_to_viewport_callback: Callable
var design_size_to_viewport_callback: Callable
var play_click_callback: Callable
var play_panel_open_callback: Callable


func show(
		parent: Control,
		font: Font,
		bg_texture: Texture2D,
		npc_texture: Texture2D,
		box_texture: Texture2D,
		regular_option_texture: Texture2D,
		free_option_texture: Texture2D,
		next_button_texture: Texture2D,
		wumingfen_audio: AudioStream,
		end_bgm_audio: AudioStream,
		on_finished: Callable,
		design_to_viewport: Callable,
		design_size_to_viewport: Callable,
		play_click: Callable,
		play_panel_open: Callable
) -> void:
	owner = parent
	main_font = font
	background_texture = bg_texture
	doctor_texture = npc_texture
	dialog_box_texture = box_texture
	option_texture = regular_option_texture
	custom_option_texture = free_option_texture
	next_texture = next_button_texture
	wumingfen_stream = wumingfen_audio
	end_bgm_stream = end_bgm_audio
	finish_callback = on_finished
	finished = false
	end_bgm_scheduled = false
	design_to_viewport_callback = design_to_viewport
	design_size_to_viewport_callback = design_size_to_viewport
	play_click_callback = play_click
	play_panel_open_callback = play_panel_open
	_build_scene()


func _build_scene() -> void:
	scene_root = Control.new()
	scene_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	owner.add_child(scene_root)

	var background := TextureRect.new()
	background.texture = background_texture
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(background)

	var shade := ColorRect.new()
	shade.color = Color(0.03, 0.05, 0.12, 0.24)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(shade)

	var doctor := TextureRect.new()
	doctor.texture = doctor_texture
	doctor.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	doctor.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	doctor.position = _design_to_viewport(Vector2(330, 50))
	doctor.size = _design_size_to_viewport(Vector2(690, 1115))
	doctor.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(doctor)

	_build_options()
	_build_dialogue_box()
	_show_player_line()


func _build_options() -> void:
	options_container = Control.new()
	options_container.set_anchors_preset(Control.PRESET_FULL_RECT)
	scene_root.add_child(options_container)

	for index in range(OPTIONS.size()):
		var texture := custom_option_texture if index == 2 else option_texture
		var button := TextureButton.new()
		button.texture_normal = texture
		button.texture_hover = texture
		button.texture_pressed = texture
		button.ignore_texture_size = true
		button.stretch_mode = TextureButton.STRETCH_SCALE
		button.position = _design_to_viewport(Vector2(1392, 312 + index * 126))
		button.size = _design_size_to_viewport(Vector2(862, 110))
		button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		button.pressed.connect(_choose_option.bind(index))
		options_container.add_child(button)

		var label := Label.new()
		label.text = OPTIONS[index]
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		label.add_theme_font_override("font", main_font)
		label.add_theme_font_size_override("font_size", 28)
		label.add_theme_color_override("font_color", Color.WHITE)
		label.position = _design_to_viewport(Vector2(1438, 320 + index * 126))
		label.size = _design_size_to_viewport(Vector2(770, 74))
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		options_container.add_child(label)


func _build_dialogue_box() -> void:
	var box := TextureRect.new()
	box.texture = dialog_box_texture
	box.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	box.stretch_mode = TextureRect.STRETCH_SCALE
	box.position = _design_to_viewport(Vector2(118, 836))
	box.size = _design_size_to_viewport(Vector2(2327, 296))
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(box)

	speaker_label = Label.new()
	speaker_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	speaker_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	speaker_label.add_theme_font_override("font", main_font)
	speaker_label.add_theme_font_size_override("font_size", 42)
	speaker_label.add_theme_color_override("font_color", Color.WHITE)
	speaker_label.position = _design_to_viewport(Vector2(348, 842))
	speaker_label.size = _design_size_to_viewport(Vector2(440, 60))
	scene_root.add_child(speaker_label)

	dialogue_label = Label.new()
	dialogue_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	dialogue_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.add_theme_font_override("font", main_font)
	dialogue_label.add_theme_font_size_override("font_size", 31)
	dialogue_label.add_theme_color_override("font_color", Color.WHITE)
	dialogue_label.position = _design_to_viewport(Vector2(306, 906))
	dialogue_label.size = _design_size_to_viewport(Vector2(1830, 170))
	scene_root.add_child(dialogue_label)

	next_button = TextureButton.new()
	next_button.texture_normal = next_texture
	next_button.texture_hover = next_texture
	next_button.texture_pressed = next_texture
	next_button.ignore_texture_size = true
	next_button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	next_button.position = _design_to_viewport(Vector2(2258, 1042))
	next_button.size = _design_size_to_viewport(Vector2(97, 27))
	next_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	next_button.pressed.connect(_advance_dialogue)
	scene_root.add_child(next_button)


func _show_player_line() -> void:
	speaker_label.text = "玩家"
	dialogue_label.text = PLAYER_LINE
	pages.clear()
	page_index = 0
	selected_option = -1
	next_button.visible = true


func _choose_option(index: int) -> void:
	play_click_callback.call()
	_schedule_end_bgm()
	selected_option = index
	if options_container != null and is_instance_valid(options_container):
		options_container.visible = false

	if index == 0:
		_play_wumingfen_once()
		_show_doctor_pages([OPTION_ONE_REPLY, "玩家被抹杀"])
	elif index == 1:
		_show_doctor_pages(OPTION_TWO_REPLIES)
	else:
		_show_custom_question_input()


func _show_doctor_pages(reply_pages: Array[String]) -> void:
	speaker_label.text = "医生"
	pages = reply_pages.duplicate()
	page_index = 0
	dialogue_label.text = pages[0]


func _advance_dialogue() -> void:
	play_click_callback.call()
	if pages.is_empty():
		return
	page_index += 1
	if page_index >= pages.size():
		next_button.visible = false
		_finish_dialogue()
		return
	dialogue_label.text = pages[page_index]


func _play_wumingfen_once() -> void:
	if wumingfen_stream == null:
		return
	one_shot_bgm = AudioStreamPlayer.new()
	one_shot_bgm.stream = wumingfen_stream
	owner.add_child(one_shot_bgm)
	one_shot_bgm.finished.connect(func():
		one_shot_bgm.queue_free()
	)
	one_shot_bgm.play()


func _schedule_end_bgm() -> void:
	if end_bgm_scheduled or end_bgm_stream == null:
		return
	end_bgm_scheduled = true
	var timer := owner.get_tree().create_timer(5.0)
	timer.timeout.connect(_play_end_bgm_once)


func _play_end_bgm_once() -> void:
	if end_bgm_stream == null:
		return
	end_bgm_player = AudioStreamPlayer.new()
	end_bgm_player.stream = end_bgm_stream
	owner.add_child(end_bgm_player)
	end_bgm_player.finished.connect(func():
		end_bgm_player.queue_free()
	)
	end_bgm_player.play()


func _finish_dialogue() -> void:
	if finished:
		return
	finished = true
	var timer := owner.get_tree().create_timer(0.4)
	timer.timeout.connect(func():
		if scene_root != null and is_instance_valid(scene_root):
			scene_root.queue_free()
		scene_root = null
		if input_layer != null and is_instance_valid(input_layer):
			input_layer.queue_free()
		input_layer = null
		if finish_callback.is_valid():
			finish_callback.call({
				"final_choice": selected_option + 1,
				"custom_question_used": selected_option == 2,
			})
	)


func _show_custom_question_input() -> void:
	if input_layer != null and is_instance_valid(input_layer):
		return
	input_layer = CanvasLayer.new()
	input_layer.layer = 30
	owner.add_child(input_layer)

	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	input_layer.add_child(root)

	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.58)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(shade)

	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -560
	panel.offset_top = -240
	panel.offset_right = 560
	panel.offset_bottom = 240
	root.add_child(panel)

	var page := VBoxContainer.new()
	page.add_theme_constant_override("separation", 18)
	panel.add_child(page)

	var title := Label.new()
	title.text = "继续追问医生"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_override("font", main_font)
	title.add_theme_font_size_override("font_size", 34)
	page.add_child(title)

	var edit := TextEdit.new()
	edit.custom_minimum_size = Vector2(1000, 210)
	edit.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
	edit.add_theme_font_override("font", main_font)
	edit.add_theme_font_size_override("font_size", 28)
	page.add_child(edit)

	var submit := Button.new()
	submit.text = "提交"
	submit.focus_mode = Control.FOCUS_NONE
	submit.pressed.connect(func():
		var question := edit.text.strip_edges()
		if question.is_empty():
			return
		_close_custom_input()
		_request_ai_reply(question)
	)
	page.add_child(submit)


func _close_custom_input() -> void:
	if input_layer != null and is_instance_valid(input_layer):
		input_layer.queue_free()
	input_layer = null


func _request_ai_reply(question: String) -> void:
	speaker_label.text = "医生"
	dialogue_label.text = "……"
	pages.clear()
	page_index = 0

	var api_key := _get_dashscope_api_key()
	if api_key.is_empty():
		_apply_ai_reply(AI_FALLBACK_REPLY)
		return

	request = HTTPRequest.new()
	owner.add_child(request)
	request.request_completed.connect(_on_ai_reply_completed)

	var payload := {
		"model": OS.get_environment("DASHSCOPE_MODEL") if OS.get_environment("DASHSCOPE_MODEL") != "" else "qwen-turbo",
		"input": {
			"prompt": "%s\n\n玩家发问：%s\n\n请以医生第一人称回复，依据玩家语气判断透露多少真相，控制在180字以内。" % [AI_CONTEXT, question],
		},
		"parameters": {
			"temperature": 0.65,
			"max_tokens": 240,
		},
	}
	var headers := [
		"Authorization: Bearer %s" % api_key,
		"Content-Type: application/json",
	]
	var err := request.request("https://dashscope.aliyuncs.com/api/v1/services/aigc/text-generation/generation", headers, HTTPClient.METHOD_POST, JSON.stringify(payload))
	if err != OK:
		_apply_ai_reply(AI_FALLBACK_REPLY)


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


func _on_ai_reply_completed(_result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	var reply := AI_FALLBACK_REPLY
	if response_code >= 200 and response_code < 300:
		var parsed = JSON.parse_string(body.get_string_from_utf8())
		if parsed is Dictionary:
			var output = parsed.get("output", {})
			if output is Dictionary:
				reply = String(output.get("text", reply)).strip_edges()
	if reply.is_empty():
		reply = AI_FALLBACK_REPLY
	_apply_ai_reply(reply)
	if request != null and is_instance_valid(request):
		request.queue_free()
	request = null


func _apply_ai_reply(reply: String) -> void:
	_show_doctor_pages([reply])


func _design_to_viewport(position: Vector2) -> Vector2:
	return design_to_viewport_callback.call(position) as Vector2


func _design_size_to_viewport(size: Vector2) -> Vector2:
	return design_size_to_viewport_callback.call(size) as Vector2
