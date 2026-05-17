extends Control

const FRAME_DIR := "res://assets/videos/login_title_intro_frames"
const FRAME_RATE := 30.0

var frames: Array[Texture2D] = []
var frame_index := 0
var elapsed := 0.0
var image_view: TextureRect


func _ready() -> void:
	_build_layout()
	_load_frames()
	if frames.is_empty():
		SceneRouter.go_login()
		return
	image_view.texture = frames[0]


func _process(delta: float) -> void:
	if frames.is_empty():
		return
	elapsed += delta
	var next_index: int = int(elapsed * FRAME_RATE)
	if next_index >= frames.size():
		SceneRouter.go_login()
		return
	if next_index != frame_index:
		frame_index = next_index
		image_view.texture = frames[frame_index]


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event := event as InputEventMouseButton
		if mouse_event.button_index == MOUSE_BUTTON_LEFT and mouse_event.pressed:
			SceneRouter.go_login()
	elif event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_cancel"):
		SceneRouter.go_login()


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


func _load_frames() -> void:
	var dir := DirAccess.open(FRAME_DIR)
	if dir == null:
		return
	var file_names: PackedStringArray = dir.get_files()
	file_names.sort()
	for file_name in file_names:
		if not file_name.ends_with(".jpg"):
			continue
		var texture: Texture2D = load("%s/%s" % [FRAME_DIR, file_name]) as Texture2D
		if texture != null:
			frames.append(texture)
