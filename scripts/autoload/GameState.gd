extends Node

const DOCTOR_NPC_ID := "doctor"
const CAT_REWARD_ITEM_ID := "喵主子的赏赐"
const LEGACY_CAT_ITEM_ID := "cat"

var is_new_account: bool = true
var player_name: String = "未命名"
var player_gender: String = ""
var current_day: int = 1
var play_time_seconds: int = 0

var inventory: Array[String] = []
var changlang_stamina_state: String = "full"
var unlocked_achievements: Array[String] = []
var unlocked_endings: Array[String] = []
var unlocked_npc_archives: Array[String] = []
var npc_archives: Dictionary = {
	DOCTOR_NPC_ID: {
		"name": "医生",
		"favor": 100,
		"description": "医院里的医生。看起来知道一些医疗设备异动背后的传闻。",
	},
}


func start_as_old_player() -> void:
	is_new_account = false
	if player_name == "" or player_name == "未命名":
		player_name = "老玩家"


func start_as_new_account() -> void:
	is_new_account = true


func set_player_name(new_name: String) -> void:
	var trimmed := new_name.strip_edges()
	player_name = trimmed if trimmed != "" else "未命名"


func set_player_gender(new_gender: String) -> void:
	player_gender = new_gender if new_gender == "male" or new_gender == "female" else ""


func add_item(item_id: String) -> void:
	if item_id == LEGACY_CAT_ITEM_ID:
		item_id = CAT_REWARD_ITEM_ID
	if not inventory.has(item_id):
		inventory.append(item_id)


func set_changlang_stamina_state(state: String) -> void:
	if state == "full" or state == "partial" or state == "empty":
		changlang_stamina_state = state


func unlock_achievement(achievement_id: String) -> void:
	if not unlocked_achievements.has(achievement_id):
		unlocked_achievements.append(achievement_id)


func unlock_ending(ending_id: String) -> void:
	if not unlocked_endings.has(ending_id):
		unlocked_endings.append(ending_id)


func unlock_npc_archive(archive_id: String) -> void:
	if not unlocked_npc_archives.has(archive_id):
		unlocked_npc_archives.append(archive_id)
	_ensure_npc(archive_id)


func has_item(item_id: String) -> bool:
	return inventory.has(item_id)


func is_changlang_stamina_full() -> bool:
	return changlang_stamina_state == "full"


func change_npc_favor(npc_id: String, delta: int) -> void:
	_ensure_npc(npc_id)
	npc_archives[npc_id]["favor"] = int(npc_archives[npc_id].get("favor", 100)) + delta


func get_npc_archive(npc_id: String) -> Dictionary:
	_ensure_npc(npc_id)
	return npc_archives[npc_id]


func create_save_data() -> Dictionary:
	return {
		"is_new_account": is_new_account,
		"player_name": player_name,
		"player_gender": player_gender,
		"current_day": current_day,
		"play_time_seconds": play_time_seconds,
		"inventory": inventory,
		"changlang_stamina_state": changlang_stamina_state,
		"unlocked_achievements": unlocked_achievements,
		"unlocked_endings": unlocked_endings,
		"unlocked_npc_archives": unlocked_npc_archives,
		"npc_archives": npc_archives,
	}


func apply_save_data(data: Dictionary) -> void:
	is_new_account = data.get("is_new_account", true)
	player_name = data.get("player_name", "未命名")
	player_gender = data.get("player_gender", "")
	current_day = data.get("current_day", 1)
	play_time_seconds = data.get("play_time_seconds", 0)
	inventory.assign(data.get("inventory", []))
	_normalize_inventory()
	changlang_stamina_state = data.get("changlang_stamina_state", "full")
	unlocked_achievements.assign(data.get("unlocked_achievements", []))
	unlocked_endings.assign(data.get("unlocked_endings", []))
	unlocked_npc_archives.assign(data.get("unlocked_npc_archives", []))
	var saved_archives = data.get("npc_archives", {})
	if typeof(saved_archives) == TYPE_DICTIONARY:
		for npc_id in saved_archives.keys():
			if typeof(saved_archives[npc_id]) == TYPE_DICTIONARY:
				npc_archives[npc_id] = saved_archives[npc_id]
	for npc_id in unlocked_npc_archives:
		_ensure_npc(String(npc_id))
	_ensure_npc(DOCTOR_NPC_ID)


func _ensure_npc(npc_id: String) -> void:
	if npc_archives.has(npc_id):
		return
	if npc_id == DOCTOR_NPC_ID:
		npc_archives[npc_id] = {
			"name": "医生",
			"favor": 100,
			"description": "医院里的医生。看起来知道一些医疗设备异动背后的传闻。",
		}
	else:
		npc_archives[npc_id] = {
			"name": npc_id,
			"favor": 100,
			"description": "",
		}


func _normalize_inventory() -> void:
	if inventory.has(LEGACY_CAT_ITEM_ID):
		inventory.erase(LEGACY_CAT_ITEM_ID)
		if not inventory.has(CAT_REWARD_ITEM_ID):
			inventory.append(CAT_REWARD_ITEM_ID)
