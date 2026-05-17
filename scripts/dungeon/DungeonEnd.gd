extends Control

const RESULT_SFX := preload("res://assets/audio/button_click.mp3")
const REWARD_SFX := preload("res://assets/audio/button_click.mp3")
const ACHIEVEMENT_SFX := preload("res://assets/audio/button_click.mp3")


func _ready() -> void:
	_play_result_audio()
	var page := UiFactory.make_page(
		"\u526f\u672c\u7ed3\u675f",
		"\u89e3\u9501\u7ed3\u5c40\uff1a%s\n\u83b7\u5f97\u6210\u5c31\uff1a%s\n\u83b7\u5f97\u7269\u54c1\uff1a%s" % [
			_format_array(GameState.unlocked_endings),
			_format_array(GameState.unlocked_achievements),
			_format_array(GameState.inventory),
		]
	)
	add_child(page)
	page.add_child(UiFactory.make_button("\u8fd4\u56de\u5927\u5385", Callable(SceneRouter, "go_lobby")))
	page.add_child(UiFactory.make_button("\u518d\u6765\u4e00\u6b21", Callable(SceneRouter, "go_dungeon")))


func _play_result_audio() -> void:
	for stream in [RESULT_SFX, REWARD_SFX, ACHIEVEMENT_SFX]:
		var player := AudioStreamPlayer.new()
		player.stream = stream
		add_child(player)
		player.finished.connect(player.queue_free)
		player.play()


func _format_array(values: Array) -> String:
	if values.is_empty():
		return "\u6682\u65e0"
	var text_values := PackedStringArray()
	for value in values:
		text_values.append(str(value))
	return ", ".join(text_values)
