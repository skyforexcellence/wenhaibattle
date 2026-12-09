extends Node2D

const OpenSourceLicenses = preload("res://scripts/manus/open_source_licenses.gd")
const HoloUI = preload("res://scripts/holo_ui.gd")
const BG = preload("res://assets/game/runtime_ink_sea.png")
const SCHOLAR = preload("res://assets/game/runtime_scholar.png")
const UI_FONT = preload("res://assets/template/fonts/ui_regular.tres")
const MEDIUM_FONT = preload("res://assets/template/fonts/ui_medium.tres")
const BOLD_FONT = preload("res://assets/template/fonts/ui_bold.tres")
const TITLE_FONT = preload("res://assets/template/fonts/display/display_title.tres")
const DISPLAY_FONT = preload("res://assets/template/fonts/display/display_bold.tres")
const W := 1280.0
const H := 720.0

var bg_sprite: Sprite2D
var scholar_sprite: Sprite2D
var launch_button: Button
var licenses_button: Button
var t := 0.0
var best_score := 0
var starting := false

func _ready() -> void:
	bg_sprite = Sprite2D.new()
	bg_sprite.texture = BG
	bg_sprite.position = Vector2(W * 0.5, H * 0.5)
	bg_sprite.scale = Vector2(W / float(BG.get_width()), H / float(BG.get_height()))
	bg_sprite.z_index = -10
	add_child(bg_sprite)
	scholar_sprite = Sprite2D.new()
	scholar_sprite.texture = SCHOLAR
	scholar_sprite.position = Vector2(1000, 395)
	scholar_sprite.scale = Vector2(0.34, 0.34)
	scholar_sprite.z_index = -2
	add_child(scholar_sprite)
	var config := ConfigFile.new()
	if config.load("user://stargrave_save.cfg") == OK:
		best_score = int(config.get_value("progress", "best_score", 0))
	_make_controls()
	HoloUI.add_crt_overlay(self, Vector2(W, H), 1, 0.18)
	set_process(true)
	set_process_unhandled_input(true)
	queue_redraw()

func _make_controls() -> void:
	launch_button = Button.new()
	launch_button.name = "LaunchButton"
	launch_button.text = "開始破陣"
	launch_button.position = Vector2(112, 424)
	launch_button.size = Vector2(340, 62)
	launch_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	launch_button.add_theme_font_override("font", BOLD_FONT)
	launch_button.add_theme_font_size_override("font_size", 24)
	launch_button.add_theme_color_override("font_color", Color("#17231f"))
	launch_button.add_theme_color_override("font_hover_color", Color("#17231f"))
	launch_button.add_theme_color_override("font_pressed_color", Color("#17231f"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#d9bd78")
	normal.border_color = Color("#f1dfaa")
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(8)
	normal.content_margin_top = 12
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#f0d99a")
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#b89750")
	for state: String in ["normal", "hover", "pressed", "focus"]:
		launch_button.add_theme_stylebox_override(state, normal if state in ["normal", "focus"] else (hover if state == "hover" else pressed))
	launch_button.pressed.connect(_start_game)
	add_child(launch_button)
	licenses_button = Button.new()
	licenses_button.name = "OpenSourceLicensesButton"
	licenses_button.text = "開源軟體聲明"
	licenses_button.position = Vector2(40, 674)
	licenses_button.size = Vector2(190, 26)
	licenses_button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	licenses_button.add_theme_font_override("font", UI_FONT)
	licenses_button.add_theme_font_size_override("font_size", 12)
	licenses_button.add_theme_color_override("font_color", Color(0.78, 0.82, 0.78))
	licenses_button.add_theme_color_override("font_hover_color", Color(1.0, 0.91, 0.65))
	licenses_button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	licenses_button.add_theme_stylebox_override("hover", StyleBoxEmpty.new())	
	licenses_button.pressed.connect(func(): OpenSourceLicenses.open(self))
	add_child(licenses_button)
	launch_button.grab_focus()

func _process(delta: float) -> void:
	t += delta
	bg_sprite.position = Vector2(W * 0.5 + sin(t * 0.07) * 8.0, H * 0.5 + cos(t * 0.06) * 5.0)
	scholar_sprite.position = Vector2(1000 + sin(t * 1.15) * 8.0, 394 + sin(t * 1.7) * 5.0)
	scholar_sprite.rotation = sin(t * 0.7) * 0.012
	queue_redraw()

func _unhandled_input(event: InputEvent) -> void:
	if starting or not (event is InputEventKey and event.pressed and not event.echo):
		return
	if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE]:
		_start_game()

func _start_game() -> void:
	if starting:
		return
	starting = true
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _draw() -> void:
	# Darken the left side for copy while keeping the generated ink landscape visible.
	draw_rect(Rect2(0, 0, 690, H), Color(0.025, 0.055, 0.075, 0.80))
	draw_polygon(PackedVector2Array([Vector2(690, 0), Vector2(860, 0), Vector2(860, H), Vector2(690, H)]), PackedColorArray([Color(0.025, 0.055, 0.075, 0.80), Color(0.025, 0.055, 0.075, 0.0), Color(0.025, 0.055, 0.075, 0.0), Color(0.025, 0.055, 0.075, 0.80)]))
	draw_line(Vector2(112, 122), Vector2(188, 122), Color("#d9bd78"), 3.0)
	draw_string(MEDIUM_FONT, Vector2(112, 110), "文言文 × 彈幕躲避", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#d9bd78"))
	draw_string(TITLE_FONT, Vector2(102, 232), "文海破陣", HORIZONTAL_ALIGNMENT_LEFT, 590, 74, Color("#f3e7c8"))
	draw_string(DISPLAY_FONT, Vector2(114, 278), "以答為劍，破義迷陣", HORIZONTAL_ALIGNMENT_LEFT, 540, 26, Color("#d9bd78"))
	draw_string(UI_FONT, Vector2(114, 324), "三百詞目藏於墨海；辨明詞義，擊退幻影。", HORIZONTAL_ALIGNMENT_LEFT, 570, 18, Color("#e6e6dc"))
	draw_string(UI_FONT, Vector2(114, 356), "答對發動強擊，閃避錯義彈幕，迎戰關底首領。", HORIZONTAL_ALIGNMENT_LEFT, 570, 17, Color("#b8c8c3"))
	draw_string(BOLD_FONT, Vector2(112, 526), "操作提示", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#d9bd78"))
	draw_string(UI_FONT, Vector2(112, 557), "WASD／方向鍵移動　·　1–4 選擇答案", HORIZONTAL_ALIGNMENT_LEFT, 570, 16, Color("#f0efe5"))
	draw_string(UI_FONT, Vector2(112, 585), "觸控：拖曳移動，點選答案　·　Esc 暫停", HORIZONTAL_ALIGNMENT_LEFT, 570, 15, Color("#c0cec8"))
	draw_string(UI_FONT, Vector2(112, 628), "高頻字　／　通假字　／　古今異義", HORIZONTAL_ALIGNMENT_LEFT, 570, 14, Color("#d4d8ce"))
	draw_string(MEDIUM_FONT, Vector2(878, 565), "執卷破陣　・　卓星書生", HORIZONTAL_ALIGNMENT_CENTER, 246, 17, Color("#f1dfaa"))
	draw_string(UI_FONT, Vector2(878, 592), "長按／拖曳即可穿行墨海", HORIZONTAL_ALIGNMENT_CENTER, 246, 13, Color("#d0d8d1"))
	draw_string(MEDIUM_FONT, Vector2(0, 43), "最高紀錄　%06d" % best_score, HORIZONTAL_ALIGNMENT_CENTER, W, 15, Color("#e7d8b0"))
