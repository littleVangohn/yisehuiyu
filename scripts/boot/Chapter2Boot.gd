extends Control

const DESIGN_SIZE := Vector2(2532, 1170)
const CAT_ITEM_ID := "喵主子的赏赐"
const LEGACY_CAT_ITEM_ID := "cat"
const SAVE_FRAME_DIR := "res://assets/videos/save_frames"
const MAOCATCH_FRAME_DIR := "res://assets/videos/maocatch_frames"
const UPSAFE_FRAME_DIR := "res://assets/videos/upsafe_frames"
const UNSAFE_FRAME_DIR := "res://assets/videos/unsafe_frames"
const WINDOW_FRAME_DIR := "res://assets/videos/window_frames"
const DUBAI_FRAME_DIR := "res://assets/videos/dubai_frames"
const OPENDOOR_FRAME_DIR := "res://assets/videos/opendoor_frames"
const ROBOT_FRAME_DIR := "res://assets/videos/robot_frames"
const ELECTRICSTOP_FRAME_DIR := "res://assets/videos/electricstop_frames"
const BAOAN_FRAME_DIR := "res://assets/videos/baoan_frames"
const OS_FRAME_DIR := "res://assets/videos/os_frames"
const OSTWO_FRAME_DIR := "res://assets/videos/ostwo_frames"
const NEXTMEET_FRAME_DIR := "res://assets/videos/nextmeet_frames"
const FINISH_FRAME_DIR := "res://assets/videos/finish_frames"
const SAVE_FRAME_RATE := 60.0
const MAOCATCH_FRAME_RATE := 30.0
const UPSAFE_FRAME_RATE := 24.0
const UNSAFE_FRAME_RATE := 30.0
const WINDOW_FRAME_RATE := 30.0
const DUBAI_FRAME_RATE := 30.0
const OPENDOOR_FRAME_RATE := 30.0
const ROBOT_FRAME_RATE := 30.0
const ELECTRICSTOP_FRAME_RATE := 24.0
const BAOAN_FRAME_RATE := 24.0
const OS_FRAME_RATE := 30.0
const OSTWO_FRAME_RATE := 30.0
const NEXTMEET_FRAME_RATE := 30.0
const FINISH_FRAME_RATE := 30.0
const POWER_INVESTIGATION_SCRIPT := preload("res://scripts/boot/PowerInvestigation.gd")
const FINAL_DOCTOR_DIALOGUE_SCRIPT := preload("res://scripts/boot/FinalDoctorDialogue.gd")
const SETTLEMENT_PAGE_SCRIPT := preload("res://scripts/boot/SettlementPage.gd")
const MAIN_FONT := preload("res://assets/fonts/title.otf")
const BACKGROUND_TEXTURE := preload("res://assets/images/对话背景.png")
const DOCTOR_TEXTURE := preload("res://assets/icons/医生.png")
const DIALOG_BOX_TEXTURE := preload("res://assets/icons/对话框.png")
const OPTION_TEXTURE := preload("res://assets/icons/选项.png")
const CUSTOM_OPTION_TEXTURE := preload("res://assets/icons/自定义选项.png")
const NEXT_TEXTURE := preload("res://assets/icons/下一页对话框.png")
const SETTINGS_TEXTURE := preload("res://assets/icons/settings.png")
const INVENTORY_TEXTURE := preload("res://assets/icons/inventory.png")
const SETTING_PAGE_TEXTURE := preload("res://assets/images/setting.png")
const BACK_TEXTURE := preload("res://assets/icons/back_lobby.png")
const BACK_LOBBY_TEXT_TEXTURE := preload("res://assets/icons/back_lobby1.png")
const SAVE_LOAD_TEXT_TEXTURE := preload("res://assets/icons/Save and Load.png")
const NPC_ARCHIVE_TEXT_TEXTURE := preload("res://assets/icons/npc_archive1.png")
const SHOP_TEXT_TEXTURE := preload("res://assets/icons/shop.png")
const STORY_RECALL_TEXT_TEXTURE := preload("res://assets/icons/story_recall.png")
const WARD_BACKGROUND_TEXTURE := preload("res://assets/images/全景.png")
const WINDOW_CLUE_TEXTURE := preload("res://assets/images/窗户.png")
const BEDDING_CLUE_TEXTURE := preload("res://assets/images/凌乱被褥.png")
const STAIN_CLUE_TEXTURE := preload("res://assets/images/水渍.png")
const CABLE_CLUE_TEXTURE := preload("res://assets/images/杂乱电缆.png")
const CLUE_TEXTS := {
	"window": "线索：打开的窗户",
	"bedding": "线索：凌乱的被褥",
	"stain": "线索：地上有大滩不明水渍",
	"cable": "线索：医疗设备杂乱的电缆",
}
const WARD_SEARCH_HINT := "不要乱动房间内东西！后果自负！确认收集完所有线索再点击“门”"
const ROBOT_DISCOVERY_TEXT := "你发现了一个奇怪的机器人，决定跟上去看看"
const CHENG_XIAO_INFO_ITEM_ID := "程晓身份信息"
const CHENG_XIAO_INFO := "程晓身份信息\n\n年龄：32岁     生日：2016年9月20日\n与吴峰育有一个九岁女儿\n前妻\n被死者家暴\n职业未知"
const BUTTON_CLICK_PATH := "res://assets/audio/button_click.mp3"
const PANEL_OPEN_PATH := "res://assets/audio/panel_open.mp3"
const FIND_AUDIO_PATH := "res://assets/audio/find.mp3"
const WUMINGFEN_AUDIO_PATH := "res://assets/audio/wumingfen.mp3"
const END_BGM_AUDIO_PATH := "res://assets/audio/end.bgm.mp3"
const SETTINGS_BACK_RECT := Rect2(138, 78, 110, 90)
const SETTINGS_MENU_ITEMS: Array[Dictionary] = [
	{"texture": BACK_LOBBY_TEXT_TEXTURE, "rect": Rect2(570, 202, 367, 159), "title": "返回大厅"},
	{"texture": NPC_ARCHIVE_TEXT_TEXTURE, "rect": Rect2(1408, 288, 263, 159), "title": "NPC档案", "type": "npc_archive"},
	{"texture": SAVE_LOAD_TEXT_TEXTURE, "rect": Rect2(825, 750, 275, 155), "title": "存档读档"},
	{"texture": SHOP_TEXT_TEXTURE, "rect": Rect2(1368, 928, 292, 160), "title": "商城"},
	{"texture": STORY_RECALL_TEXT_TEXTURE, "rect": Rect2(1990, 635, 367, 159), "title": "故事回溯"},
]
const PLAYER_LINE := "到底是什么情况，终于逃出来了。"
const OPTIONS: Array[String] = [
	"医生医生我受伤了，赶紧帮我包扎啊!!站在那里看不到伤员吗",
	"医生，我不知道发生什么了，被一群医疗设备追着跑，怎么回事?",
	"医生医生，我力竭了求帮忙",
]
const DOCTOR_REPLIES: Array[Array] = [
	["...(扔下一卷绷带)"],
	["不需要担心，这是正常的。", "之前这里发生过一起命案，一个男人服用过量药物不慎坠楼后，一直有这样的灵异事件发生。"],
	["(扔下一卷绷带)不需要担心，用上这个会好起来的。", "之前这里发生过一起命案，一个男人服用过量药物不慎坠楼后，一直有这样的灵异事件发生。"],
]
const POST_WARD_PLAYER_LINE := "走出病房后，医生像是早已等在门外。"
const POST_WARD_OPTIONS: Array[String] = [
	"好巧啊医生，我对于这个案子有些不同的看法...你能告诉我一些案件详情吗?",
	"医生，这个案子不对劲...死者死因并非意外！",
	"（自行输入）",
]
const FINAL_OPTIONS: Array[String] = [
	"继续在走廊逛逛",
	"继续追问医生（自己输入）",
]
const POST_WARD_DOCTOR_REPLIES: Array[Array] = [
	[
		"死者吴峰有一个女儿，他与前妻程晓关系很糟。",
		"【医生回忆】女人与男人生前关系恶劣疏离，吴峰曾对妻女实施暴力。",
		"总之我很心疼程晓...至于那个人渣的死亡还能为阿晓带来一笔体恤金的话，也是死不足惜了。",
	],
	[
		"此言差矣。我想警方调查这么久也没有结果。",
		"不小心使用过量药物出现幻觉这个医疗事故，医院已经为此担责，赔付了死者妻女一笔体恤金了。",
	],
]
const EX_WIFE_INFO_ITEM_ID := "死者前妻身份信息"
const DASHSCOPE_CONFIG_PATH := "C:/Users/ty/Desktop/cat_final/core/water_recommender.py"
const AI_FALLBACK_REPLY := "我只能说，吴峰和程晓的关系并不像病历里写得那么平静。有人长期忍受伤害，也有人以为自己是在保护她们。至于更多细节，现在还不是说出口的时候。"
const AI_PROMPT_CONTEXT := "你扮演悬疑游戏中的医生NPC。人设：医生暗恋死者吴峰的前妻程晓，想守护程晓与其女儿。程晓与前夫吴峰生前关系恶劣，吴峰曾在病房内殴打程晓及其女儿并索要巨款。程晓失手用花瓶将吴峰打休克。医生发现吴峰只是休克后，为阻止吴峰继续骚扰程晓，策划谋杀：利用智能医疗系统断网后安全协议失效，在仓库电源和监控中断时篡改送药机器人本地指令，导致过量注射；网络恢复后记录不会删除。之后医生用医疗设备电缆、冰块、尸体重量与敞开窗户制造坠楼假象，又利用六楼平台无应急消防通道的建筑漏洞拖延救援。回答玩家时不要直接暴露完整真相，只能透露局部碎片；口吻克制、回避、带有保护程晓的私心。"

var image_view: TextureRect
var frames: Array[Texture2D] = []
var frame_rate := MAOCATCH_FRAME_RATE
var frame_index := 0
var elapsed := 0.0
var intro_playing := false
var video_phase := ""
var scene_root: Control
var options_container: Control
var speaker_label: Label
var dialogue_label: Label
var next_button: TextureButton
var next_button_hint: Label
var dialogue_pages: Array[String] = []
var dialogue_page_index := 0
var dialogue_mode := "initial"
var current_player_line := PLAYER_LINE
var current_options: Array[String] = OPTIONS.duplicate()
var current_doctor_replies: Array[Array] = DOCTOR_REPLIES.duplicate()
var current_selected_option := -1
var final_choice_active := false
var final_custom_question_active := false
var corridor_return_ready := false
var panel_layer: CanvasLayer
var settings_layer: CanvasLayer
var sfx_player: AudioStreamPlayer
var panel_sfx_player: AudioStreamPlayer
var find_audio_player: AudioStreamPlayer
var ai_request: HTTPRequest
var custom_input_layer: CanvasLayer
var clue_layer: CanvasLayer
var clue_data: Array[Dictionary] = []
var ward_content: Control
var ward_panorama_design_size := Vector2.ZERO
var ward_pan_x := 0.0
var ward_dragging := false
var ward_drag_start := Vector2.ZERO
var ward_drag_start_x := 0.0
var ward_drag_moved := false
var power_investigation: RefCounted
var final_doctor_dialogue: RefCounted
var settlement_page: RefCounted


func _ready() -> void:
	get_viewport().content_scale_size = DESIGN_SIZE
	SaveManager.load_game()
	power_investigation = POWER_INVESTIGATION_SCRIPT.new()
	final_doctor_dialogue = FINAL_DOCTOR_DIALOGUE_SCRIPT.new()
	settlement_page = SETTLEMENT_PAGE_SCRIPT.new()
	_build_audio()
	_build_layout()
	_play_intro_frames()


func _process(delta: float) -> void:
	if not intro_playing or frames.is_empty():
		return

	elapsed += delta
	var next_index: int = int(elapsed * frame_rate)
	if next_index >= frames.size():
		intro_playing = false
		set_process(false)
		_finish_current_video_phase()
		return

	if next_index != frame_index:
		frame_index = next_index
		image_view.texture = frames[frame_index]


func _finish_current_video_phase() -> void:
	match video_phase:
		"cat_intro":
			_show_dialogue_scene()
		"stamina_result":
			_play_dubai_frames()
		"dubai":
			_show_ward_scene()
		"window_video":
			_return_to_ward_after_window_video()
		"opendoor":
			_show_post_ward_dialogue_scene()
		"robot":
			_play_electricstop_frames()
		"electricstop":
			_show_power_stop_scene()
		"baoan":
			_play_os_frames()
		"os":
			_show_compute_login_scene()
		"ostwo":
			_play_nextmeet_frames()
		"nextmeet":
			_show_final_doctor_dialogue()
		"finish":
			_return_to_lobby_from_finish()
		_:
			_show_dialogue_scene()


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


func _play_intro_frames() -> void:
	if Chapter2Preload.has_intro_frames():
		var preloaded := Chapter2Preload.take_intro_frames()
		frames = preloaded["frames"]
		frame_rate = float(preloaded["frame_rate"])
		video_phase = String(preloaded["phase"])
		image_view.visible = true
		frame_index = 0
		elapsed = 0.0
		intro_playing = true
		set_process(true)
		image_view.texture = frames[0]
		return

	var has_cat := GameState.has_item(CAT_ITEM_ID) or GameState.has_item(LEGACY_CAT_ITEM_ID)
	video_phase = "cat_intro"
	var frame_dir := SAVE_FRAME_DIR if has_cat else MAOCATCH_FRAME_DIR
	frame_rate = SAVE_FRAME_RATE if has_cat else MAOCATCH_FRAME_RATE
	_play_frame_sequence(frame_dir, frame_rate)


func _play_stamina_result_frames() -> void:
	if scene_root != null and is_instance_valid(scene_root):
		scene_root.queue_free()
	scene_root = null
	if panel_layer != null and is_instance_valid(panel_layer):
		panel_layer.queue_free()
	panel_layer = null
	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.queue_free()
	settings_layer = null
	if clue_layer != null and is_instance_valid(clue_layer):
		clue_layer.queue_free()
	clue_layer = null

	var stamina_is_full := GameState.is_changlang_stamina_full()
	video_phase = "stamina_result"
	var frame_dir := UPSAFE_FRAME_DIR if stamina_is_full else UNSAFE_FRAME_DIR
	var selected_frame_rate := UPSAFE_FRAME_RATE if stamina_is_full else UNSAFE_FRAME_RATE
	_play_frame_sequence(frame_dir, selected_frame_rate)


func _play_dubai_frames() -> void:
	video_phase = "dubai"
	_play_find_audio()
	_play_frame_sequence(DUBAI_FRAME_DIR, DUBAI_FRAME_RATE)


func _play_frame_sequence(frame_dir: String, selected_frame_rate: float) -> void:
	frame_rate = selected_frame_rate
	frames = _load_frames(frame_dir)
	if frames.is_empty():
		push_error("Cannot load intro frames: %s" % frame_dir)
		_finish_current_video_phase()
		return

	image_view.visible = true
	frame_index = 0
	elapsed = 0.0
	intro_playing = true
	set_process(true)
	image_view.texture = frames[0]


func _load_frames(frame_dir: String) -> Array[Texture2D]:
	var loaded_frames: Array[Texture2D] = []
	var dir := DirAccess.open(frame_dir)
	if dir == null:
		return loaded_frames

	var file_names: PackedStringArray = dir.get_files()
	file_names.sort()
	for file_name in file_names:
		if not file_name.ends_with(".jpg"):
			continue
		var texture: Texture2D = load("%s/%s" % [frame_dir, file_name]) as Texture2D
		if texture != null:
			loaded_frames.append(texture)

	return loaded_frames


func _show_dialogue_scene() -> void:
	frames.clear()
	image_view.visible = false
	dialogue_mode = "initial"
	current_player_line = PLAYER_LINE
	current_options = OPTIONS.duplicate()
	current_doctor_replies = DOCTOR_REPLIES.duplicate()
	_build_dialogue_scene()


func _show_ward_scene() -> void:
	frames.clear()
	image_view.visible = false
	_build_ward_scene()


func _build_dialogue_scene() -> void:
	scene_root = Control.new()
	scene_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(scene_root)

	panel_layer = CanvasLayer.new()
	panel_layer.layer = 10
	add_child(panel_layer)

	var background := TextureRect.new()
	background.texture = BACKGROUND_TEXTURE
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

	var top_bar := ColorRect.new()
	top_bar.color = Color(0.03, 0.06, 0.14, 0.46)
	top_bar.set_anchors_preset(Control.PRESET_TOP_WIDE)
	top_bar.offset_top = 68
	top_bar.offset_bottom = 150
	top_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(top_bar)

	var time_label := Label.new()
	time_label.text = "13:13"
	time_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	time_label.add_theme_font_override("font", MAIN_FONT)
	time_label.add_theme_font_size_override("font_size", 36)
	time_label.add_theme_color_override("font_color", Color.WHITE)
	time_label.set_anchors_preset(Control.PRESET_TOP_WIDE)
	time_label.offset_top = 64
	time_label.offset_bottom = 120
	scene_root.add_child(time_label)

	var doctor := TextureRect.new()
	doctor.texture = DOCTOR_TEXTURE
	doctor.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	doctor.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	doctor.position = _design_to_viewport(Vector2(330, 50))
	doctor.size = _design_size_to_viewport(Vector2(690, 1115))
	doctor.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(doctor)

	_build_right_menu()
	_build_options()
	_build_dialogue_box()
	_show_player_line()


func _show_post_ward_dialogue_scene() -> void:
	frames.clear()
	image_view.visible = false
	dialogue_mode = "post_ward"
	current_player_line = POST_WARD_PLAYER_LINE
	current_options = POST_WARD_OPTIONS.duplicate()
	current_doctor_replies = POST_WARD_DOCTOR_REPLIES.duplicate()
	_build_dialogue_scene()


func _build_ward_scene() -> void:
	scene_root = Control.new()
	scene_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(scene_root)

	panel_layer = CanvasLayer.new()
	panel_layer.layer = 10
	add_child(panel_layer)

	clue_layer = CanvasLayer.new()
	clue_layer.layer = 15
	add_child(clue_layer)

	ward_pan_x = 0.0
	ward_dragging = false
	ward_drag_moved = false
	ward_panorama_design_size = _get_ward_panorama_design_size()

	var viewport_clip := Control.new()
	viewport_clip.set_anchors_preset(Control.PRESET_FULL_RECT)
	viewport_clip.clip_contents = true
	scene_root.add_child(viewport_clip)

	ward_content = Control.new()
	ward_content.position = Vector2.ZERO
	ward_content.size = ward_panorama_design_size * _get_design_scale().y
	viewport_clip.add_child(ward_content)

	var background := TextureRect.new()
	background.texture = WARD_BACKGROUND_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.position = Vector2.ZERO
	background.size = ward_content.size
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ward_content.add_child(background)

	_prepare_clues()

	var click_area := Control.new()
	click_area.set_anchors_preset(Control.PRESET_FULL_RECT)
	click_area.mouse_filter = Control.MOUSE_FILTER_STOP
	click_area.gui_input.connect(_on_ward_input)
	scene_root.add_child(click_area)

	_build_ward_hint()
	_build_right_menu()


func _build_ward_hint() -> void:
	var label := Label.new()
	label.text = WARD_SEARCH_HINT
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", 26)
	label.add_theme_color_override("font_color", Color(1.0, 0.92, 0.72))
	label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.85))
	label.add_theme_constant_override("shadow_offset_x", 2)
	label.add_theme_constant_override("shadow_offset_y", 2)
	label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	label.offset_left = 120
	label.offset_top = -72
	label.offset_right = -120
	label.offset_bottom = -24
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(label)


func _prepare_clues() -> void:
	clue_data = [
		{"id": "window", "texture": WINDOW_CLUE_TEXTURE, "rect": _ward_rect_from_image(Rect2(275, 75, 465, 325))},
		{"id": "bedding", "texture": BEDDING_CLUE_TEXTURE, "rect": _ward_rect_from_image(Rect2(650, 355, 650, 190))},
		{"id": "stain", "texture": STAIN_CLUE_TEXTURE, "rect": _ward_rect_from_image(Rect2(315, 575, 760, 115))},
		{"id": "cable", "texture": CABLE_CLUE_TEXTURE, "rect": _ward_rect_from_image(Rect2(1210, 335, 210, 285))},
	]


func _on_ward_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event := event as InputEventMouseButton
		if mouse_event.pressed and mouse_event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_set_ward_pan_x(ward_pan_x + 120.0)
			return
		if mouse_event.pressed and mouse_event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_set_ward_pan_x(ward_pan_x - 120.0)
			return

		if mouse_event.button_index != MOUSE_BUTTON_LEFT:
			return

		if mouse_event.pressed:
			ward_dragging = true
			ward_drag_start = mouse_event.position
			ward_drag_start_x = ward_pan_x
			ward_drag_moved = false
			return

		if not ward_dragging:
			return

		ward_dragging = false
		if ward_drag_moved:
			return

		if _is_ward_door_position(mouse_event.position):
			if not _has_collected_all_ward_clues():
				_show_ward_notice("还没有收集完所有线索，先别碰门。")
				return
			_play_opendoor_video()
			return

		var clue := _get_clue_at_position(mouse_event.position)
		if clue.is_empty():
			return

		_collect_clue(clue)
		return

	if event is InputEventMouseMotion and ward_dragging:
		var motion_event := event as InputEventMouseMotion
		var delta_x := motion_event.position.x - ward_drag_start.x
		if absf(delta_x) > 6.0:
			ward_drag_moved = true
		_set_ward_pan_x(ward_drag_start_x + delta_x)


func _get_clue_at_position(viewport_position: Vector2) -> Dictionary:
	var design_position := _viewport_to_ward_design_position(viewport_position)
	for clue in clue_data:
		var rect: Rect2 = clue["rect"]
		if rect.has_point(design_position):
			return clue

	return {}


func _viewport_to_ward_design_position(viewport_position: Vector2) -> Vector2:
	return (viewport_position - Vector2(ward_pan_x, 0.0)) / _get_design_scale().y


func _ward_rect_from_image(image_rect: Rect2) -> Rect2:
	var image_size := WARD_BACKGROUND_TEXTURE.get_size()
	var scale := ward_panorama_design_size.y / image_size.y
	return Rect2(image_rect.position * scale, image_rect.size * scale)


func _is_ward_door_position(viewport_position: Vector2) -> bool:
	var door_rect := _ward_rect_from_image(Rect2(1495, 150, 420, 810))
	return door_rect.has_point(_viewport_to_ward_design_position(viewport_position))


func _has_collected_all_ward_clues() -> bool:
	for clue in clue_data:
		if not GameState.has_item(String(clue["id"])):
			return false
	return true


func _show_ward_notice(text: String) -> void:
	_play_click()
	if clue_layer == null or not is_instance_valid(clue_layer):
		return
	for child in clue_layer.get_children():
		child.queue_free()

	var notice := PanelContainer.new()
	notice.set_anchors_preset(Control.PRESET_CENTER)
	notice.offset_left = -430
	notice.offset_top = -90
	notice.offset_right = 430
	notice.offset_bottom = 90
	clue_layer.add_child(notice)

	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", 32)
	label.custom_minimum_size = Vector2(860, 180)
	notice.add_child(label)

	var timer := get_tree().create_timer(1.6)
	timer.timeout.connect(func():
		if notice != null and is_instance_valid(notice):
			notice.queue_free()
	)


func _set_ward_pan_x(value: float) -> void:
	var viewport_width := get_viewport_rect().size.x
	var content_width := ward_panorama_design_size.x * _get_design_scale().y
	ward_pan_x = clampf(value, minf(0.0, viewport_width - content_width), 0.0)
	if ward_content != null and is_instance_valid(ward_content):
		ward_content.position.x = ward_pan_x


func _get_ward_panorama_design_size() -> Vector2:
	var image_size := WARD_BACKGROUND_TEXTURE.get_size()
	return Vector2(image_size.x * DESIGN_SIZE.y / image_size.y, DESIGN_SIZE.y)


func _collect_clue(clue: Dictionary) -> void:
	var id := String(clue["id"])
	var clue_text := String(CLUE_TEXTS.get(id, id))
	if not GameState.has_item(id):
		GameState.inventory.append(id)
		SaveManager.save_game()

	_play_panel_open()
	if id == "window":
		_play_window_video()
		return
	_show_clue_popup(clue, clue_text)


func _play_window_video() -> void:
	if clue_layer != null and is_instance_valid(clue_layer):
		for child in clue_layer.get_children():
			child.queue_free()
	if scene_root != null and is_instance_valid(scene_root):
		scene_root.visible = false
	if panel_layer != null and is_instance_valid(panel_layer):
		panel_layer.visible = false
	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.queue_free()
	settings_layer = null

	video_phase = "window_video"
	_play_frame_sequence(WINDOW_FRAME_DIR, WINDOW_FRAME_RATE)


func _play_opendoor_video() -> void:
	_play_panel_open()
	if clue_layer != null and is_instance_valid(clue_layer):
		for child in clue_layer.get_children():
			child.queue_free()
	if scene_root != null and is_instance_valid(scene_root):
		scene_root.queue_free()
	scene_root = null
	if panel_layer != null and is_instance_valid(panel_layer):
		panel_layer.queue_free()
	panel_layer = null
	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.queue_free()
	settings_layer = null
	if clue_layer != null and is_instance_valid(clue_layer):
		clue_layer.queue_free()
	clue_layer = null

	video_phase = "opendoor"
	_play_frame_sequence(OPENDOOR_FRAME_DIR, OPENDOOR_FRAME_RATE)


func _return_to_ward_after_window_video() -> void:
	image_view.visible = false
	if scene_root != null and is_instance_valid(scene_root):
		scene_root.visible = true
	if panel_layer != null and is_instance_valid(panel_layer):
		panel_layer.visible = true
	_show_cheng_xiao_info_popup()


func _show_cheng_xiao_info_popup() -> void:
	if clue_layer == null or not is_instance_valid(clue_layer):
		return
	if not GameState.has_item(CHENG_XIAO_INFO_ITEM_ID):
		GameState.inventory.append(CHENG_XIAO_INFO_ITEM_ID)
		SaveManager.save_game()
	for child in clue_layer.get_children():
		child.queue_free()

	var blocker := Control.new()
	blocker.set_anchors_preset(Control.PRESET_FULL_RECT)
	blocker.mouse_filter = Control.MOUSE_FILTER_STOP
	blocker.gui_input.connect(func(event: InputEvent):
		if event is InputEventMouseButton and (event as InputEventMouseButton).pressed:
			_play_click()
			blocker.queue_free()
	)
	clue_layer.add_child(blocker)

	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.45)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	blocker.add_child(shade)

	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -560
	panel.offset_top = -265
	panel.offset_right = 560
	panel.offset_bottom = 265
	blocker.add_child(panel)

	var label := Label.new()
	label.text = CHENG_XIAO_INFO
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", 38)
	label.custom_minimum_size = Vector2(1120, 530)
	panel.add_child(label)


func _show_clue_popup(clue: Dictionary, clue_text: String) -> void:
	for child in clue_layer.get_children():
		child.queue_free()

	var blocker := Control.new()
	blocker.set_anchors_preset(Control.PRESET_FULL_RECT)
	blocker.mouse_filter = Control.MOUSE_FILTER_STOP
	blocker.gui_input.connect(func(event: InputEvent):
		if event is InputEventMouseButton and (event as InputEventMouseButton).pressed:
			_play_click()
			blocker.queue_free()
	)
	clue_layer.add_child(blocker)

	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.48)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	blocker.add_child(shade)

	var image := TextureRect.new()
	image.texture = clue["texture"]
	image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	image.set_anchors_preset(Control.PRESET_CENTER)
	image.offset_left = -430
	image.offset_top = -320
	image.offset_right = 430
	image.offset_bottom = 250
	image.mouse_filter = Control.MOUSE_FILTER_IGNORE
	blocker.add_child(image)

	var label := Label.new()
	label.text = clue_text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", 38)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.set_anchors_preset(Control.PRESET_CENTER)
	label.offset_left = -520
	label.offset_top = 235
	label.offset_right = 520
	label.offset_bottom = 310
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	blocker.add_child(label)

	var tween := create_tween()
	image.scale = Vector2(0.82, 0.82)
	image.modulate.a = 0.0
	label.modulate.a = 0.0
	tween.tween_property(image, "modulate:a", 1.0, 0.16)
	tween.parallel().tween_property(image, "scale", Vector2.ONE, 0.22).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(label, "modulate:a", 1.0, 0.18)


func _build_right_menu() -> void:
	var right_menu := VBoxContainer.new()
	right_menu.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	right_menu.offset_left = -250
	right_menu.offset_top = 74
	right_menu.offset_right = -88
	right_menu.offset_bottom = 330
	right_menu.add_theme_constant_override("separation", 24)
	scene_root.add_child(right_menu)
	right_menu.add_child(_make_icon_button("设置", SETTINGS_TEXTURE, _show_settings_layer, Vector2(92, 82), true))
	right_menu.add_child(_make_icon_button("", INVENTORY_TEXTURE, _show_inventory_panel, Vector2(140, 118), false))


func _build_options() -> void:
	options_container = Control.new()
	options_container.set_anchors_preset(Control.PRESET_FULL_RECT)
	scene_root.add_child(options_container)

	for index in range(current_options.size()):
		var texture := CUSTOM_OPTION_TEXTURE if index == 2 else OPTION_TEXTURE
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
		label.text = current_options[index]
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		label.add_theme_font_override("font", MAIN_FONT)
		label.add_theme_font_size_override("font_size", 28)
		label.add_theme_color_override("font_color", Color.WHITE)
		label.position = _design_to_viewport(Vector2(1438, 320 + index * 126))
		label.size = _design_size_to_viewport(Vector2(770, 74))
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		options_container.add_child(label)


func _build_dialogue_box() -> void:
	var box := TextureRect.new()
	box.texture = DIALOG_BOX_TEXTURE
	box.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	box.stretch_mode = TextureRect.STRETCH_SCALE
	box.position = _design_to_viewport(Vector2(118, 836))
	box.size = _design_size_to_viewport(Vector2(2327, 296))
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(box)

	speaker_label = Label.new()
	speaker_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	speaker_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	speaker_label.add_theme_font_override("font", MAIN_FONT)
	speaker_label.add_theme_font_size_override("font_size", 42)
	speaker_label.add_theme_color_override("font_color", Color.WHITE)
	speaker_label.position = _design_to_viewport(Vector2(348, 842))
	speaker_label.size = _design_size_to_viewport(Vector2(440, 60))
	scene_root.add_child(speaker_label)

	dialogue_label = Label.new()
	dialogue_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	dialogue_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.add_theme_font_override("font", MAIN_FONT)
	dialogue_label.add_theme_font_size_override("font_size", 31)
	dialogue_label.add_theme_color_override("font_color", Color.WHITE)
	dialogue_label.position = _design_to_viewport(Vector2(306, 906))
	dialogue_label.size = _design_size_to_viewport(Vector2(1830, 170))
	scene_root.add_child(dialogue_label)

	next_button = TextureButton.new()
	next_button.texture_normal = NEXT_TEXTURE
	next_button.texture_hover = NEXT_TEXTURE
	next_button.texture_pressed = NEXT_TEXTURE
	next_button.ignore_texture_size = true
	next_button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	next_button.position = _design_to_viewport(Vector2(2258, 1042))
	next_button.size = _design_size_to_viewport(Vector2(97, 27))
	next_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	next_button.pressed.connect(_advance_dialogue)
	scene_root.add_child(next_button)

	next_button_hint = Label.new()
	next_button_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	next_button_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	next_button_hint.add_theme_font_override("font", MAIN_FONT)
	next_button_hint.add_theme_font_size_override("font_size", 26)
	next_button_hint.add_theme_color_override("font_color", Color.WHITE)
	next_button_hint.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	next_button_hint.add_theme_constant_override("shadow_offset_x", 2)
	next_button_hint.add_theme_constant_override("shadow_offset_y", 2)
	next_button_hint.position = _design_to_viewport(Vector2(2135, 1000))
	next_button_hint.size = _design_size_to_viewport(Vector2(220, 42))
	next_button_hint.visible = false
	next_button_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(next_button_hint)


func _show_player_line() -> void:
	speaker_label.text = "玩家"
	dialogue_label.text = current_player_line
	dialogue_pages.clear()
	dialogue_page_index = 0
	current_selected_option = -1
	final_choice_active = false
	final_custom_question_active = false
	corridor_return_ready = false
	next_button.visible = true
	if next_button_hint != null:
		next_button_hint.visible = false


func _choose_option(index: int) -> void:
	_play_click()
	if final_choice_active:
		_choose_final_option(index)
		return
	current_selected_option = index
	if dialogue_mode == "initial" and index == 0:
		GameState.change_npc_favor(GameState.DOCTOR_NPC_ID, -10)
		SaveManager.save_game()
	if dialogue_mode == "post_ward" and index == 2:
		final_custom_question_active = false
		_show_custom_question_input()
		return
	options_container.visible = false
	speaker_label.text = "医生"
	dialogue_pages.assign(current_doctor_replies[index])
	dialogue_page_index = 0
	dialogue_label.text = dialogue_pages[0]
	next_button.visible = true


func _advance_dialogue() -> void:
	_play_click()
	if corridor_return_ready:
		_show_corridor_background()
		return
	if dialogue_pages.is_empty():
		if options_container != null and is_instance_valid(options_container):
			options_container.visible = true
		return
	dialogue_page_index += 1
	if dialogue_page_index >= dialogue_pages.size():
		_finish_dialogue_sequence()
		return
	dialogue_label.text = dialogue_pages[dialogue_page_index]
	next_button.visible = true


func _finish_dialogue_sequence() -> void:
	if dialogue_mode == "initial":
		_play_stamina_result_frames()
		return
	if dialogue_mode == "post_ward":
		_grant_ex_wife_info()
		_show_final_options()
		return


func _show_final_options() -> void:
	final_choice_active = true
	final_custom_question_active = false
	corridor_return_ready = false
	current_options = FINAL_OPTIONS.duplicate()
	dialogue_pages.clear()
	dialogue_page_index = 0
	speaker_label.text = "玩家"
	dialogue_label.text = "接下来要怎么做？"
	next_button.visible = false
	if next_button_hint != null:
		next_button_hint.visible = false
	if options_container != null and is_instance_valid(options_container):
		options_container.queue_free()
	_build_options()


func _choose_final_option(index: int) -> void:
	final_choice_active = false
	if options_container != null and is_instance_valid(options_container):
		options_container.visible = false
	match index:
		0:
			speaker_label.text = "玩家"
			dialogue_label.text = "先在走廊里再看看。"
			dialogue_pages.clear()
			corridor_return_ready = true
			_set_next_button_action_hint("走廊逛逛")
		1:
			final_custom_question_active = true
			current_selected_option = 2
			_show_custom_question_input()


func _set_next_button_action_hint(text: String) -> void:
	next_button.visible = true
	if next_button_hint != null:
		next_button_hint.text = text
		next_button_hint.visible = true


func _show_corridor_background() -> void:
	corridor_return_ready = false
	if next_button_hint != null:
		next_button_hint.visible = false
	next_button.visible = false
	if scene_root != null and is_instance_valid(scene_root):
		for child in scene_root.get_children():
			child.queue_free()

	var background := TextureRect.new()
	background.texture = BACKGROUND_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(background)
	_build_right_menu()
	_show_robot_discovery_text()


func _show_robot_discovery_text() -> void:
	var label := Label.new()
	label.text = ROBOT_DISCOVERY_TEXT
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", 30)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	label.add_theme_constant_override("shadow_offset_x", 2)
	label.add_theme_constant_override("shadow_offset_y", 2)
	label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	label.offset_left = 120
	label.offset_top = -110
	label.offset_right = -120
	label.offset_bottom = -54
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scene_root.add_child(label)

	label.modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(label, "modulate:a", 1.0, 0.25)

	var timer := get_tree().create_timer(1.0)
	timer.timeout.connect(_play_robot_frames)


func _play_robot_frames() -> void:
	if scene_root != null and is_instance_valid(scene_root):
		scene_root.queue_free()
	scene_root = null
	if panel_layer != null and is_instance_valid(panel_layer):
		panel_layer.queue_free()
	panel_layer = null
	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.queue_free()
	settings_layer = null

	video_phase = "robot"
	_play_frame_sequence(ROBOT_FRAME_DIR, ROBOT_FRAME_RATE)


func _play_electricstop_frames() -> void:
	video_phase = "electricstop"
	_play_frame_sequence(ELECTRICSTOP_FRAME_DIR, ELECTRICSTOP_FRAME_RATE)


func _show_power_stop_scene() -> void:
	frames.clear()
	image_view.visible = false
	scene_root = Control.new()
	scene_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(scene_root)

	panel_layer = CanvasLayer.new()
	panel_layer.layer = 10
	add_child(panel_layer)

	power_investigation.show_power_stop_scene(
		scene_root,
		panel_layer,
		MAIN_FONT,
		Callable(self, "_build_right_menu"),
		Callable(self, "_get_design_scale"),
		Callable(self, "_play_click"),
		Callable(self, "_play_panel_open"),
		Callable(self, "_play_baoan_video")
	)


func _play_baoan_video() -> void:
	_play_panel_open()
	if scene_root != null and is_instance_valid(scene_root):
		scene_root.queue_free()
	scene_root = null
	if panel_layer != null and is_instance_valid(panel_layer):
		panel_layer.queue_free()
	panel_layer = null
	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.queue_free()
	settings_layer = null
	video_phase = "baoan"
	_play_frame_sequence(BAOAN_FRAME_DIR, BAOAN_FRAME_RATE)


func _play_os_frames() -> void:
	video_phase = "os"
	_play_frame_sequence(OS_FRAME_DIR, OS_FRAME_RATE)


func _show_compute_login_scene() -> void:
	frames.clear()
	image_view.visible = false
	scene_root = Control.new()
	scene_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(scene_root)

	panel_layer = CanvasLayer.new()
	panel_layer.layer = 10
	add_child(panel_layer)

	power_investigation.show_compute_login_scene(
		scene_root,
		panel_layer,
		MAIN_FONT,
		Callable(self, "_get_design_scale"),
		Callable(self, "_play_click"),
		Callable(self, "_play_ostwo_frames")
	)


func _play_ostwo_frames() -> void:
	if scene_root != null and is_instance_valid(scene_root):
		scene_root.queue_free()
	scene_root = null
	if panel_layer != null and is_instance_valid(panel_layer):
		panel_layer.queue_free()
	panel_layer = null
	video_phase = "ostwo"
	_play_frame_sequence(OSTWO_FRAME_DIR, OSTWO_FRAME_RATE)


func _play_nextmeet_frames() -> void:
	video_phase = "nextmeet"
	_play_frame_sequence(NEXTMEET_FRAME_DIR, NEXTMEET_FRAME_RATE)


func _show_final_doctor_dialogue() -> void:
	frames.clear()
	image_view.visible = false
	_stop_find_audio()
	final_doctor_dialogue.show(
		self,
		MAIN_FONT,
		BACKGROUND_TEXTURE,
		DOCTOR_TEXTURE,
		DIALOG_BOX_TEXTURE,
		OPTION_TEXTURE,
		CUSTOM_OPTION_TEXTURE,
		NEXT_TEXTURE,
		load(WUMINGFEN_AUDIO_PATH) as AudioStream,
		load(END_BGM_AUDIO_PATH) as AudioStream,
		Callable(self, "_show_settlement_page"),
		Callable(self, "_design_to_viewport"),
		Callable(self, "_design_size_to_viewport"),
		Callable(self, "_play_click"),
		Callable(self, "_play_panel_open")
	)


func _show_settlement_page(final_summary: Dictionary) -> void:
	var fade := ColorRect.new()
	fade.color = Color(0, 0, 0, 0)
	fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(fade)

	var tween := create_tween()
	tween.tween_property(fade, "color:a", 1.0, 0.8)
	tween.tween_callback(func():
		if scene_root != null and is_instance_valid(scene_root):
			scene_root.queue_free()
		scene_root = null
		settlement_page.show(
			self,
			MAIN_FONT,
			_build_settlement_summary(final_summary),
			Callable(self, "_play_finish_frames")
		)
		fade.queue_free()
	)


func _build_settlement_summary(final_summary: Dictionary) -> Dictionary:
	var archive := GameState.get_npc_archive(GameState.DOCTOR_NPC_ID)
	var collected_clues := 0
	for clue in clue_data:
		if GameState.has_item(String(clue["id"])):
			collected_clues += 1
	return {
		"doctor_favor": int(archive.get("favor", 100)),
		"inventory_count": GameState.inventory.size(),
		"ward_clues_collected": collected_clues,
		"ward_clues_total": clue_data.size(),
		"final_choice": final_summary.get("final_choice", "未知"),
		"custom_question_used": final_summary.get("custom_question_used", false),
	}


func _play_finish_frames() -> void:
	video_phase = "finish"
	_play_frame_sequence(FINISH_FRAME_DIR, FINISH_FRAME_RATE)


func _return_to_lobby_from_finish() -> void:
	SceneRouter.go_lobby()


func _show_custom_question_input() -> void:
	if custom_input_layer != null and is_instance_valid(custom_input_layer):
		return
	custom_input_layer = CanvasLayer.new()
	custom_input_layer.layer = 30
	add_child(custom_input_layer)

	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	custom_input_layer.add_child(root)

	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.55)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(shade)

	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -520
	panel.offset_top = -180
	panel.offset_right = 520
	panel.offset_bottom = 180
	root.add_child(panel)

	var page := VBoxContainer.new()
	page.add_theme_constant_override("separation", 22)
	page.custom_minimum_size = Vector2(1040, 360)
	panel.add_child(page)

	var title := Label.new()
	title.text = "询问医生"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.add_theme_font_override("font", MAIN_FONT)
	title.add_theme_font_size_override("font_size", 38)
	page.add_child(title)

	var edit := TextEdit.new()
	edit.custom_minimum_size = Vector2(960, 145)
	edit.placeholder_text = "输入你想追问的内容"
	page.add_child(edit)

	var actions := HBoxContainer.new()
	actions.alignment = BoxContainer.ALIGNMENT_CENTER
	actions.add_theme_constant_override("separation", 28)
	page.add_child(actions)

	var submit := Button.new()
	submit.text = "询问"
	submit.focus_mode = Control.FOCUS_NONE
	submit.pressed.connect(func():
		var question := edit.text.strip_edges()
		if question == "":
			question = "医生，你到底还隐瞒了什么?"
		_close_custom_input()
		_request_ai_doctor_reply(question)
	)
	actions.add_child(submit)

	var cancel := Button.new()
	cancel.text = "取消"
	cancel.focus_mode = Control.FOCUS_NONE
	cancel.pressed.connect(func():
		_close_custom_input()
		current_selected_option = -1
	)
	actions.add_child(cancel)


func _close_custom_input() -> void:
	if custom_input_layer != null and is_instance_valid(custom_input_layer):
		custom_input_layer.queue_free()
	custom_input_layer = null


func _request_ai_doctor_reply(question: String) -> void:
	options_container.visible = false
	speaker_label.text = "医生"
	dialogue_pages.clear()
	dialogue_page_index = 0
	dialogue_label.text = "……"
	next_button.visible = false

	var api_key := _get_dashscope_api_key()
	if api_key == "":
		_apply_ai_doctor_reply(AI_FALLBACK_REPLY)
		return

	if ai_request != null and is_instance_valid(ai_request):
		ai_request.queue_free()
	ai_request = HTTPRequest.new()
	add_child(ai_request)
	ai_request.request_completed.connect(_on_ai_doctor_reply_completed)

	var payload := {
		"model": OS.get_environment("DASHSCOPE_MODEL") if OS.get_environment("DASHSCOPE_MODEL") != "" else "qwen-turbo",
		"input": {
			"prompt": "%s\n\n玩家追问：%s\n\n请以医生第一人称回复，控制在120字内。" % [AI_PROMPT_CONTEXT, question],
		},
		"parameters": {
			"max_tokens": 140,
			"temperature": 0.75,
		},
	}
	var headers := [
		"Authorization: Bearer %s" % api_key,
		"Content-Type: application/json",
	]
	var err := ai_request.request("https://dashscope.aliyuncs.com/api/v1/services/aigc/text-generation/generation", headers, HTTPClient.METHOD_POST, JSON.stringify(payload))
	if err != OK:
		_apply_ai_doctor_reply(AI_FALLBACK_REPLY)


func _get_dashscope_api_key() -> String:
	var env_key := OS.get_environment("DASHSCOPE_API_KEY")
	if env_key != "":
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


func _on_ai_doctor_reply_completed(_result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	var reply := AI_FALLBACK_REPLY
	if response_code >= 200 and response_code < 300:
		var parsed = JSON.parse_string(body.get_string_from_utf8())
		if typeof(parsed) == TYPE_DICTIONARY:
			var output = parsed.get("output", {})
			if typeof(output) == TYPE_DICTIONARY:
				reply = String(output.get("text", reply)).strip_edges()
				if output.has("choices"):
					var choices = output.get("choices", [])
					if typeof(choices) == TYPE_ARRAY and not choices.is_empty() and typeof(choices[0]) == TYPE_DICTIONARY:
						var message = choices[0].get("message", {})
						if typeof(message) == TYPE_DICTIONARY:
							reply = String(message.get("content", reply)).strip_edges()
	if reply == "":
		reply = AI_FALLBACK_REPLY
	_apply_ai_doctor_reply(reply)


func _apply_ai_doctor_reply(reply: String) -> void:
	dialogue_pages = [reply]
	dialogue_page_index = 0
	dialogue_label.text = reply
	next_button.visible = true
	if dialogue_mode == "post_ward" and final_custom_question_active:
		corridor_return_ready = true
		_set_next_button_action_hint("回到走廊")


func _grant_ex_wife_info() -> void:
	if not GameState.has_item(EX_WIFE_INFO_ITEM_ID):
		GameState.inventory.append(EX_WIFE_INFO_ITEM_ID)
		SaveManager.save_game()


func _make_icon_button(label_text: String, texture: Texture2D, callback: Callable, icon_size: Vector2, show_label: bool) -> VBoxContainer:
	var box := VBoxContainer.new()
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 4)
	box.custom_minimum_size = Vector2(maxf(115.0, icon_size.x), icon_size.y + (34 if show_label else 0))

	var button := TextureButton.new()
	button.texture_normal = texture
	button.texture_hover = texture
	button.texture_pressed = texture
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	button.custom_minimum_size = icon_size
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.pressed.connect(callback)
	box.add_child(button)

	if show_label:
		var label := Label.new()
		label.text = label_text
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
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
	background.texture = SETTING_PAGE_TEXTURE
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_SCALE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(background)

	root.add_child(_make_design_texture_button(BACK_TEXTURE, SETTINGS_BACK_RECT, _close_settings_layer))
	for item in SETTINGS_MENU_ITEMS:
		var rect: Rect2 = item["rect"]
		var texture: Texture2D = item["texture"]
		var title := String(item["title"])
		if String(item.get("type", "")) == "npc_archive":
			root.add_child(_make_design_texture_button(texture, rect, _show_npc_archive_panel))
		else:
			root.add_child(_make_design_texture_button(texture, rect, _show_settings_placeholder.bind(title)))


func _close_settings_layer() -> void:
	_play_click()
	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.queue_free()
	settings_layer = null


func _show_settings_placeholder(title: String) -> void:
	_play_panel_open()
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -360
	panel.offset_top = -180
	panel.offset_right = 360
	panel.offset_bottom = 180

	var page := VBoxContainer.new()
	page.alignment = BoxContainer.ALIGNMENT_CENTER
	page.add_theme_constant_override("separation", 24)
	page.custom_minimum_size = Vector2(720, 360)
	panel.add_child(page)

	var title_label := Label.new()
	title_label.text = title
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title_label.add_theme_font_override("font", MAIN_FONT)
	title_label.add_theme_font_size_override("font_size", 38)
	page.add_child(title_label)

	var body := Label.new()
	body.text = "该功能将在后续场景中接入"
	body.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	body.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	body.add_theme_font_override("font", MAIN_FONT)
	body.add_theme_font_size_override("font_size", 28)
	page.add_child(body)

	var close_button := Button.new()
	close_button.text = "关闭"
	close_button.focus_mode = Control.FOCUS_NONE
	close_button.pressed.connect(func():
		_play_click()
		panel.queue_free()
	)
	page.add_child(close_button)

	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.add_child(panel)
	else:
		panel_layer.add_child(panel)


func _show_npc_archive_panel() -> void:
	_play_panel_open()
	var archive := GameState.get_npc_archive(GameState.DOCTOR_NPC_ID)
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -430
	panel.offset_top = -250
	panel.offset_right = 430
	panel.offset_bottom = 250

	var page := VBoxContainer.new()
	page.alignment = BoxContainer.ALIGNMENT_CENTER
	page.add_theme_constant_override("separation", 22)
	page.custom_minimum_size = Vector2(860, 500)
	panel.add_child(page)

	var title_label := Label.new()
	title_label.text = "NPC档案"
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title_label.add_theme_font_override("font", MAIN_FONT)
	title_label.add_theme_font_size_override("font_size", 40)
	page.add_child(title_label)

	var name_label := Label.new()
	name_label.text = String(archive.get("name", "医生"))
	name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	name_label.add_theme_font_override("font", MAIN_FONT)
	name_label.add_theme_font_size_override("font_size", 34)
	page.add_child(name_label)

	var favor_label := Label.new()
	favor_label.text = "好感度：%d" % int(archive.get("favor", 100))
	favor_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	favor_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	favor_label.add_theme_font_override("font", MAIN_FONT)
	favor_label.add_theme_font_size_override("font_size", 30)
	page.add_child(favor_label)

	var description := Label.new()
	description.text = String(archive.get("description", ""))
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description.add_theme_font_override("font", MAIN_FONT)
	description.add_theme_font_size_override("font_size", 27)
	description.custom_minimum_size = Vector2(720, 120)
	page.add_child(description)

	var close_button := Button.new()
	close_button.text = "关闭"
	close_button.focus_mode = Control.FOCUS_NONE
	close_button.pressed.connect(func():
		_play_click()
		panel.queue_free()
	)
	page.add_child(close_button)

	if settings_layer != null and is_instance_valid(settings_layer):
		settings_layer.add_child(panel)
	else:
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
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.add_theme_font_override("font", MAIN_FONT)
	title.add_theme_font_size_override("font_size", 38)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)

	var close_button := Button.new()
	close_button.text = "关闭"
	close_button.focus_mode = Control.FOCUS_NONE
	close_button.pressed.connect(func():
		_play_click()
		panel.queue_free()
	)
	header.add_child(close_button)

	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 28)
	grid.add_theme_constant_override("v_separation", 28)
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.size_flags_vertical = Control.SIZE_EXPAND_FILL
	page.add_child(grid)

	if GameState.inventory.is_empty():
		var empty := Label.new()
		empty.text = "还没有收集到物品"
		empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		empty.add_theme_font_override("font", MAIN_FONT)
		empty.add_theme_font_size_override("font_size", 30)
		empty.custom_minimum_size = Vector2(780, 320)
		grid.add_child(empty)
		return

	for item_id in GameState.inventory:
		grid.add_child(_make_inventory_slot(String(item_id)))



func _make_inventory_slot(item_id: String) -> Control:
	var slot := VBoxContainer.new()
	slot.alignment = BoxContainer.ALIGNMENT_CENTER
	slot.add_theme_constant_override("separation", 8)
	slot.custom_minimum_size = Vector2(230, 210)

	var texture := _get_inventory_texture(item_id)
	if texture != null:
		var icon := TextureRect.new()
		icon.texture = texture
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.custom_minimum_size = Vector2(190, 130)
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		slot.add_child(icon)
	else:
		var icon_label := Label.new()
		icon_label.text = "喵主子的赏赐" if _is_cat_reward_item(item_id) else item_id
		icon_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		icon_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		icon_label.add_theme_font_override("font", MAIN_FONT)
		icon_label.add_theme_font_size_override("font_size", 32)
		icon_label.custom_minimum_size = Vector2(170, 130)
		slot.add_child(icon_label)

	var label := Label.new()
	label.text = _get_inventory_label(item_id)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_override("font", MAIN_FONT)
	label.add_theme_font_size_override("font_size", 22)
	label.custom_minimum_size = Vector2(220, 58)
	slot.add_child(label)
	return slot


func _get_inventory_label(item_id: String) -> String:
	if item_id == CHENG_XIAO_INFO_ITEM_ID:
		return CHENG_XIAO_INFO_ITEM_ID
	if item_id == EX_WIFE_INFO_ITEM_ID:
		return EX_WIFE_INFO_ITEM_ID
	if CLUE_TEXTS.has(item_id):
		return String(CLUE_TEXTS[item_id])
	return "喵主子的赏赐" if _is_cat_reward_item(item_id) else item_id


func _get_inventory_texture(item_id: String) -> Texture2D:
	match item_id:
		"window":
			return WINDOW_CLUE_TEXTURE
		"bedding":
			return BEDDING_CLUE_TEXTURE
		"stain":
			return STAIN_CLUE_TEXTURE
		"cable":
			return CABLE_CLUE_TEXTURE
		_:
			return null


func _is_cat_reward_item(item_id: String) -> bool:
	return item_id == CAT_ITEM_ID or item_id == LEGACY_CAT_ITEM_ID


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
	button.pressed.connect(callback)
	return button


func _build_audio() -> void:
	sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = load(BUTTON_CLICK_PATH)
	add_child(sfx_player)

	panel_sfx_player = AudioStreamPlayer.new()
	panel_sfx_player.stream = load(PANEL_OPEN_PATH)
	add_child(panel_sfx_player)

	find_audio_player = AudioStreamPlayer.new()
	var find_stream := load(FIND_AUDIO_PATH)
	if find_stream is AudioStream:
		find_stream.loop = true
		find_audio_player.stream = find_stream
	add_child(find_audio_player)


func _play_find_audio() -> void:
	if find_audio_player != null and find_audio_player.stream != null and not find_audio_player.playing:
		find_audio_player.play()


func _stop_find_audio() -> void:
	if find_audio_player != null and find_audio_player.playing:
		find_audio_player.stop()


func _play_click() -> void:
	if sfx_player != null and sfx_player.stream != null:
		sfx_player.play()


func _play_panel_open() -> void:
	if panel_sfx_player != null and panel_sfx_player.stream != null:
		panel_sfx_player.play()


func _design_to_viewport(position: Vector2) -> Vector2:
	return position * _get_design_scale()


func _design_size_to_viewport(size: Vector2) -> Vector2:
	return size * _get_design_scale()


func _get_design_scale() -> Vector2:
	return get_viewport_rect().size / DESIGN_SIZE
