extends SceneTree

var i18n: Node

const LocaleService := preload("res://autoload/i18n.gd")
var failures: Array[String] = []


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	i18n = root.get_node("I18n")
	root.size = Vector2i(1280, 720)
	if not OS.get_user_data_dir().contains("ManusLocaleAcceptance-"):
		push_error("Run localization tests with an isolated ManusLocaleAcceptance-* custom user directory.")
		quit(78)
		return
	AudioServer.set_bus_mute(0, true)
	_check(i18n.get_locale() == LocaleService.locale_for_system(OS.get_locale()), "fresh startup follows the system/browser language")
	for sample: Array in [["zh_CN", "zh-CN"], ["zh-Hans-SG", "zh-CN"], ["zh_TW", "zh-CN"], ["ZH", "zh-CN"], ["en_US", "en"], ["fr_FR", "en"], ["", "en"]]:
		_check(LocaleService.locale_for_system(sample[0]) == sample[1], "system language %s -> %s" % sample)
	var english: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://localization/en.json"))
	var chinese: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://localization/zh-CN.json"))
	var english_keys := english.keys()
	var chinese_keys := chinese.keys()
	english_keys.sort()
	chinese_keys.sort()
	_check(english_keys == chinese_keys and english_keys.size() >= 100, "complete catalog key parity")
	var font: Font = load("res://assets/template/fonts/ui_regular.tres")
	for key: String in english_keys:
		_check(_tokens(english[key]) == _tokens(chinese[key]), "placeholder parity: " + key)
		for character: String in str(english[key]) + str(chinese[key]):
			if character.unicode_at(0) >= 32:
				_check(font.has_char(character.unicode_at(0)), "bundled font glyph: " + character)
	_check(i18n.set_locale("zh-CN"), "Chinese selection accepted")
	_check(i18n.t("hud.score", {"score": "001450"}) == "得分  001450", "Chinese placeholder rendering")
	_check(i18n.save_succeeded, "language persisted successfully")
	var restarted := LocaleService.new()
	root.add_child(restarted)
	_check(restarted.get_locale() == "zh-CN", "saved Chinese survives restart")
	restarted.free()
	_check(not i18n.set_locale("unsupported") and i18n.get_locale() == "zh-CN", "invalid choice cannot change locale")
	var invalid := ConfigFile.new()
	invalid.set_value("language", "locale", "unsupported")
	invalid.save(LocaleService.SAVE_PATH)
	restarted = LocaleService.new()
	root.add_child(restarted)
	_check(restarted.get_locale() == LocaleService.locale_for_system(OS.get_locale()), "invalid saved language falls back to the system language")
	restarted.free()
	i18n.set_locale("en")
	restarted = LocaleService.new()
	root.add_child(restarted)
	_check(restarted.get_locale() == "en", "saved English wins over a Chinese system language")
	restarted.free()
	var title = load("res://scenes/title_screen.tscn").instantiate()
	root.add_child(title)
	await process_frame
	await _key(KEY_TAB)
	_check(root.gui_get_focus_owner() == title.language_buttons["en"], "Tab focuses English without launching")
	await _key(KEY_RIGHT)
	_check(root.gui_get_focus_owner() == title.language_buttons["zh-CN"], "arrow navigation focuses Chinese")
	await _key(KEY_ENTER)
	_check(i18n.get_locale() == "zh-CN" and not title.starting, "keyboard language selection does not launch")
	_check(title.language_buttons["zh-CN"].button_pressed and not title.language_buttons["en"].button_pressed, "active language is visibly selected")
	await _pointer(title.language_buttons["en"].get_global_rect().get_center(), false)
	_check(i18n.get_locale() == "en" and not title.starting, "mouse language selection does not launch")
	await _pointer(title.language_buttons["zh-CN"].get_global_rect().get_center(), true)
	_check(i18n.get_locale() == "zh-CN" and not title.starting, "touch language selection does not launch")
	title.launch_button.grab_focus()
	await _joy(JOY_BUTTON_DPAD_RIGHT)
	await _joy(JOY_BUTTON_A)
	_check(i18n.get_locale() == "en" and not title.starting, "controller language selection does not launch")
	await _joy(JOY_BUTTON_DPAD_RIGHT)
	await _joy(JOY_BUTTON_A)
	_check(i18n.get_locale() == "zh-CN" and not title.starting, "controller can select Chinese without launching")
	title.launch_button.grab_focus()
	await _key(KEY_ENTER)
	await process_frame
	var game = current_scene
	_check(title.starting and game != null and game.scene_file_path == "res://scenes/game.tscn", "Launch starts gameplay after language selection")
	title.queue_free()
	await process_frame
	if game == null:
		for failure: String in failures:
			push_error(failure)
		quit(1)
		return
	game.set_process(false)
	_check(game.dialogue.begins_with("团团："), "startup dialogue uses Chinese")
	_check(i18n.t("tuning.label.ship_speed") == "飞船速度", "tuning labels use Chinese")
	game.phase = game.Phase.PLAYING
	game.energy = 100
	game._activate_shield()
	_check(game.dialogue.contains("护盾"), "ability feedback uses Chinese")
	game._start_boss(1)
	_check(game.dialogue.contains("红线") and not game.dialogue.contains("REDLINE"), "boss name and skill placeholders use Chinese")
	game._victory()
	_check(game.dialogue.contains("四个核心"), "victory dialogue uses Chinese")
	i18n.set_locale("en")
	_check(game.dialogue.contains("Four cores"), "visible dialogue follows locale changes")
	_check(i18n.t("tuning.label.ship_speed") == "Ship speed", "tuning switches back to English")
	for child in game.get_children():
		if child is AudioStreamPlayer or child == game.bgm_player:
			child.stop()
	game.queue_free()
	await create_timer(0.25).timeout
	DirAccess.remove_absolute(ProjectSettings.globalize_path(LocaleService.SAVE_PATH))
	if failures.is_empty():
		print("[BULLET_HELL_LOCALIZATION_PASS] %d EN/CN keys; glyphs, placeholders, persistence, invalid fallback, mouse/touch/keyboard/controller, gameplay/tuning" % english_keys.size())
	else:
		for failure: String in failures:
			push_error(failure)
	quit(0 if failures.is_empty() else 1)


func _tokens(value: String) -> PackedStringArray:
	var result := PackedStringArray()
	for found: RegExMatch in RegEx.create_from_string("\\{([A-Za-z0-9_]+)\\}").search_all(value):
		result.append(found.get_string(1))
	result.sort()
	return result


func _key(code: Key) -> void:
	for pressed: bool in [true, false]:
		var event := InputEventKey.new()
		event.keycode = code
		event.pressed = pressed
		root.push_input(event, true)
		await process_frame


func _joy(button: JoyButton) -> void:
	for pressed: bool in [true, false]:
		var event := InputEventJoypadButton.new()
		event.button_index = button
		event.pressed = pressed
		root.push_input(event, true)
		await process_frame


func _pointer(position: Vector2, touch: bool) -> void:
	for pressed: bool in [true, false]:
		var event: InputEvent
		if touch:
			var contact := InputEventScreenTouch.new()
			contact.position = position
			contact.pressed = pressed
			event = contact
		else:
			var click := InputEventMouseButton.new()
			click.position = position
			click.button_index = MOUSE_BUTTON_LEFT
			click.pressed = pressed
			event = click
		root.push_input(event, true)
		await process_frame


func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)
