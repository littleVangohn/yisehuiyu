extends Node

const BOOT := "res://scenes/boot/Boot.tscn"
const LOGIN_INTRO_VIDEO := "res://scenes/login/LoginIntroVideo.tscn"
const LOGIN := "res://scenes/login/LoginScreen.tscn"
const LOBBY := "res://scenes/lobby/Lobby.tscn"
const CORRIDOR := "res://scenes/corridor/Corridor.tscn"
const LOADING := "res://scenes/loading/LoadingScreen.tscn"
const CHAPTER2_LOADING := "res://scenes/loading/Chapter2Loading.tscn"
const SAVE_LOAD := "res://scenes/save_load/SaveLoadScreen.tscn"
const DUNGEON_INTRO_VIDEO := "res://scenes/dungeon/DungeonIntroVideo.tscn"
const DUNGEON := "res://scenes/dungeon/Dungeon.tscn"
const DUNGEON_END := "res://scenes/dungeon/DungeonEnd.tscn"
const CHAPTER2_BOOT := "res://scenes/boot/Chapter2Boot.tscn"
const DUNGEON_BGM := preload("res://assets/audio/dungeon_bgm.mp3")
const CHASE_BGM_PATH := "res://assets/audio/chase.bgm.mp3"

var loading_target_scene := ""
var save_load_return_scene := DUNGEON
var resume_dungeon_intro_empty_lot := false
var dungeon_bgm_player: AudioStreamPlayer
var chase_bgm_player: AudioStreamPlayer


func go_to(path: String) -> void:
	if path != DUNGEON_INTRO_VIDEO and path != DUNGEON:
		stop_dungeon_bgm()
		stop_chase_bgm()
	get_tree().change_scene_to_file(path)


func go_to_with_loading(path: String) -> void:
	loading_target_scene = path
	go_to(LOADING)


func go_login() -> void:
	go_to(LOGIN)


func go_login_intro() -> void:
	go_to(LOGIN_INTRO_VIDEO)


func go_lobby() -> void:
	go_to(LOBBY)


func go_corridor() -> void:
	go_to(CORRIDOR)


func go_dungeon() -> void:
	go_to(DUNGEON)


func go_save_load(return_scene: String = DUNGEON, resume_empty_lot: bool = false) -> void:
	save_load_return_scene = return_scene
	resume_dungeon_intro_empty_lot = resume_empty_lot
	go_to(SAVE_LOAD)


func return_from_save_load() -> void:
	go_to(save_load_return_scene)


func should_resume_dungeon_intro_empty_lot() -> bool:
	var should_resume := resume_dungeon_intro_empty_lot
	resume_dungeon_intro_empty_lot = false
	return should_resume


func go_dungeon_with_loading() -> void:
	go_to_with_loading(DUNGEON_INTRO_VIDEO)


func go_dungeon_end() -> void:
	go_to(DUNGEON_END)


func go_chapter2() -> void:
	if Chapter2Preload.is_finished():
		go_chapter2_boot()
		return
	go_to(CHAPTER2_LOADING)


func go_chapter2_boot() -> void:
	go_to(CHAPTER2_BOOT)


func play_dungeon_bgm() -> void:
	stop_chase_bgm()
	if dungeon_bgm_player != null and is_instance_valid(dungeon_bgm_player):
		if not dungeon_bgm_player.playing:
			dungeon_bgm_player.play()
		return
	dungeon_bgm_player = AudioStreamPlayer.new()
	var stream: AudioStream = DUNGEON_BGM.duplicate()
	if stream is AudioStreamMP3:
		stream.loop = true
	dungeon_bgm_player.stream = stream
	dungeon_bgm_player.volume_db = -10.0
	add_child(dungeon_bgm_player)
	dungeon_bgm_player.play()


func stop_dungeon_bgm() -> void:
	if dungeon_bgm_player == null or not is_instance_valid(dungeon_bgm_player):
		dungeon_bgm_player = null
		return
	dungeon_bgm_player.stop()
	dungeon_bgm_player.queue_free()
	dungeon_bgm_player = null


func play_chase_bgm() -> void:
	stop_dungeon_bgm()
	if chase_bgm_player != null and is_instance_valid(chase_bgm_player):
		if not chase_bgm_player.playing:
			chase_bgm_player.play()
		return
	var stream := _load_mp3_stream(CHASE_BGM_PATH)
	if stream == null:
		return
	chase_bgm_player = AudioStreamPlayer.new()
	if stream is AudioStreamMP3:
		stream.loop = true
	chase_bgm_player.stream = stream
	chase_bgm_player.volume_db = -10.0
	add_child(chase_bgm_player)
	chase_bgm_player.play()


func stop_chase_bgm() -> void:
	if chase_bgm_player == null or not is_instance_valid(chase_bgm_player):
		chase_bgm_player = null
		return
	chase_bgm_player.stop()
	chase_bgm_player.queue_free()
	chase_bgm_player = null


func _load_mp3_stream(path: String) -> AudioStream:
	var stream := load(path) as AudioStream
	if stream != null:
		return stream.duplicate()
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return null
	var mp3_stream := AudioStreamMP3.new()
	mp3_stream.data = file.get_buffer(file.get_length())
	file.close()
	return mp3_stream
