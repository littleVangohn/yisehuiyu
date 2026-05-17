extends Node

var intro_frames: Array[Texture2D] = []
var intro_frame_rate := 30.0
var intro_phase := "cat_intro"
var frame_dir := ""
var file_names: PackedStringArray = []
var load_index := 0
var loading_started := false


func has_intro_frames() -> bool:
	return not intro_frames.is_empty()


func is_loading() -> bool:
	return loading_started and load_index < file_names.size()


func is_finished() -> bool:
	return loading_started and load_index >= file_names.size() and not intro_frames.is_empty()


func begin_intro_preload(new_frame_dir: String, new_frame_rate: float, phase: String = "cat_intro") -> void:
	if loading_started and frame_dir == new_frame_dir:
		return
	clear()
	frame_dir = new_frame_dir
	intro_frame_rate = new_frame_rate
	intro_phase = phase
	loading_started = true
	var dir := DirAccess.open(frame_dir)
	if dir == null:
		file_names = PackedStringArray()
		return
	file_names = dir.get_files()
	file_names.sort()
	var jpg_names := PackedStringArray()
	for file_name in file_names:
		if file_name.ends_with(".jpg"):
			jpg_names.append(file_name)
	file_names = jpg_names


func load_some(batch_size: int = 8) -> bool:
	if not loading_started:
		return true
	for _i in range(batch_size):
		if load_index >= file_names.size():
			return true
		var texture := load("%s/%s" % [frame_dir, file_names[load_index]]) as Texture2D
		if texture != null:
			intro_frames.append(texture)
		load_index += 1
	return load_index >= file_names.size()


func get_progress() -> float:
	if file_names.is_empty():
		return 100.0
	return float(load_index) / float(file_names.size()) * 100.0


func set_intro_frames(new_frames: Array[Texture2D], frame_rate: float, phase: String) -> void:
	intro_frames = new_frames
	intro_frame_rate = frame_rate
	intro_phase = phase


func take_intro_frames() -> Dictionary:
	var data := {
		"frames": intro_frames,
		"frame_rate": intro_frame_rate,
		"phase": intro_phase,
	}
	clear()
	return data


func clear() -> void:
	intro_frames = []
	frame_dir = ""
	file_names = PackedStringArray()
	load_index = 0
	loading_started = false
