extends PanelContainer
class_name PlaceholderPanel

const PANEL_CLOSE := preload("res://assets/audio/button_click.mp3")

@onready var title_label: Label = %TitleLabel
@onready var body_label: Label = %BodyLabel
@onready var actions: VBoxContainer = %Actions

var panel_type := ""


func setup(panel_title: String, new_panel_type: String) -> void:
	panel_type = new_panel_type
	if not is_node_ready():
		await ready
	title_label.text = panel_title
	body_label.text = _body_text(panel_type)
	UiFactory.apply_main_font(title_label, 30)
	UiFactory.apply_main_font(body_label, 20)
	_build_actions()


func _body_text(type: String) -> String:
	match type:
		"MoreMenu":
			return "\u53f3\u4e0a\u89d2\u66f4\u591a\u680f\u76ee\uff1a\u8fd4\u56de\u5927\u5385\u3001\u5b58\u6863\u8bfb\u6863\u3001NPC\u6863\u6848\u3001\u6545\u4e8b\u56de\u6eaf\u3001\u5546\u57ce\u3002"
		"InventoryPanel":
			return "\u80cc\u5305\n\u5df2\u83b7\u5f97\u7269\u54c1\uff1a%s" % _format_array(GameState.inventory)
		"AchievementPanel":
			return "\u6210\u5c31\n\u5df2\u89e3\u9501\u6210\u5c31\uff1a%s" % _format_array(GameState.unlocked_achievements)
		"NpcArchivePanel":
			return "NPC\u6863\u6848\n\u5df2\u89e3\u9501\u6863\u6848\uff1a%s" % _format_array(GameState.unlocked_npc_archives)
		"StoryRecallPanel":
			return "\u6545\u4e8b\u56de\u6eaf\n\u5df2\u89e3\u9501\u7ed3\u5c40\uff1a%s" % _format_array(GameState.unlocked_endings)
		"ShopPanel":
			return "\u5546\u57ce\n\u8fd9\u91cc\u4e4b\u540e\u63a5\u5165\u5546\u54c1\u5217\u8868\u3001\u8d27\u5e01\u548c\u8d2d\u4e70\u786e\u8ba4\u3002"
		"ArchivePanel":
			return "\u5b58\u6863\u4e0e\u8bfb\u6863\n\u8fd9\u91cc\u4e4b\u540e\u53ef\u6269\u5c55\u591a\u5b58\u6863\u69fd\u4f4d\u3002"
		_:
			return "\u754c\u9762\u5360\u4f4d\uff1a%s" % type


func _build_actions() -> void:
	for child in actions.get_children():
		child.queue_free()

	if panel_type == "MoreMenu":
		actions.add_child(UiFactory.make_button("\u8fd4\u56de\u5927\u5385", _return_lobby))
		actions.add_child(UiFactory.make_button("\u5b58\u6863\u4e0e\u8bfb\u6863", func(): setup("\u5b58\u6863\u4e0e\u8bfb\u6863", "ArchivePanel")))
		actions.add_child(UiFactory.make_button("NPC\u6863\u6848", func(): setup("NPC\u6863\u6848", "NpcArchivePanel")))
		actions.add_child(UiFactory.make_button("\u6545\u4e8b\u56de\u6eaf", func(): setup("\u6545\u4e8b\u56de\u6eaf", "StoryRecallPanel")))
		actions.add_child(UiFactory.make_button("\u5546\u57ce", func(): setup("\u5546\u57ce", "ShopPanel")))
	elif panel_type == "ArchivePanel":
		actions.add_child(UiFactory.make_button("\u5b58\u6863", _save_game))
		actions.add_child(UiFactory.make_button("\u8bfb\u6863", _load_game))

	actions.add_child(UiFactory.make_button("\u5173\u95ed", _close_panel))


func _return_lobby() -> void:
	_close_panel()
	SceneRouter.go_lobby()


func _close_panel() -> void:
	var player := AudioStreamPlayer.new()
	player.stream = PANEL_CLOSE
	get_tree().root.add_child(player)
	player.finished.connect(player.queue_free)
	player.play()
	queue_free()


func _save_game() -> void:
	var ok := SaveManager.save_game()
	UiFactory.show_message(self, "\u5b58\u6863", "\u5b58\u6863\u6210\u529f\u3002" if ok else "\u5b58\u6863\u5931\u8d25\u3002")


func _load_game() -> void:
	var ok := SaveManager.load_game()
	UiFactory.show_message(self, "\u8bfb\u6863", "\u8bfb\u6863\u6210\u529f\u3002" if ok else "\u6ca1\u6709\u627e\u5230\u53ef\u7528\u5b58\u6863\u3002")


func _format_array(values: Array) -> String:
	if values.is_empty():
		return "\u6682\u65e0"
	var text_values := PackedStringArray()
	for value in values:
		text_values.append(str(value))
	return ", ".join(text_values)
