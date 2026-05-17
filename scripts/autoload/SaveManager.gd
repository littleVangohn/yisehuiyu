extends Node

const SAVE_PATH := "user://savegame.json"
const LEGACY_PROJECT_NAME := "demobuild"


func save_game() -> bool:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		return false

	file.store_string(JSON.stringify(GameState.create_save_data(), "\t"))
	return true


func load_game() -> bool:
	for path in _get_save_paths():
		if _load_from_path(path):
			return true
	return false


func _load_from_path(path: String) -> bool:
	if not FileAccess.file_exists(path):
		return false

	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return false

	var text := file.get_as_text()
	var parsed = JSON.parse_string(text)
	if typeof(parsed) != TYPE_DICTIONARY:
		return _try_apply_inventory_from_text(text)

	GameState.apply_save_data(parsed)
	return true


func _try_apply_inventory_from_text(text: String) -> bool:
	var applied := false
	var regex := RegEx.new()
	if regex.compile('"inventory"\\s*:\\s*(\\[[^\\]]*\\])') != OK:
		return false

	var result := regex.search(text)
	if result != null:
		var parsed_inventory = JSON.parse_string(result.get_string(1))
		if typeof(parsed_inventory) == TYPE_ARRAY:
			GameState.inventory.assign(parsed_inventory)
			applied = true

	var stamina_regex := RegEx.new()
	if stamina_regex.compile('"changlang_stamina_state"\\s*:\\s*"([^"]*)"') == OK:
		var stamina_result := stamina_regex.search(text)
		if stamina_result != null:
			GameState.changlang_stamina_state = stamina_result.get_string(1)
			applied = true

	return applied


func _get_save_paths() -> Array[String]:
	var paths: Array[String] = []
	paths.append(SAVE_PATH)

	var appdata := OS.get_environment("APPDATA")

	if appdata != "":
		paths.append(appdata.path_join("Godot").path_join("app_userdata").path_join(LEGACY_PROJECT_NAME).path_join("savegame.json"))

	return paths
