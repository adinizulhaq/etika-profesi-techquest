extends Control

const QUESTION_DATA = preload("res://data/questions.gd")

# ==========================================
# WARNA TEMA TECHQUEST
# ==========================================

const COLOR_BG = Color("#F1F5F9")
const COLOR_PRIMARY = Color("#2563EB")
const COLOR_DARK = Color("#1E293B")
const COLOR_MUTED = Color("#64748B")
const COLOR_WHITE = Color("#FFFFFF")
const COLOR_BORDER = Color("#CBD5E1")
const COLOR_CORRECT = Color("#86EFAC")
const COLOR_WRONG = Color("#FCA5A5")

# ==========================================
# KONFIGURASI GAME
# ==========================================

const QUESTION_TIME = 20.0
const ANSWER_DELAY = 1.5

var questions = QUESTION_DATA.QUESTIONS
var current_question_index = 0
var score = 0
var correct_answers = 0
var wrong_answers = 0
var time_left = QUESTION_TIME

var is_answered = false
var is_help_used = false
var game_finished = false

var answer_buttons: Array[Button] = []


# ==========================================
# INISIALISASI
# ==========================================

func _ready():
	setup_layout()
	setup_background()
	setup_header()
	setup_question()
	setup_answers()
	setup_help_button()
	connect_buttons()

	load_question()


func _process(delta):
	if is_answered or game_finished:
		return

	time_left -= delta
	time_left = maxf(time_left, 0.0)

	$MarginContainer/MainVBox/TimerLabel.text = (
		"⏱ %ds" % int(ceil(time_left))
	)

	if time_left <= 0:
		submit_answer(-1)


# ==========================================
# LAYOUT
# ==========================================

func setup_layout():
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	$Background.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	$MarginContainer.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	$MarginContainer.add_theme_constant_override(
		"margin_left", 28
	)

	$MarginContainer.add_theme_constant_override(
		"margin_right", 28
	)

	$MarginContainer.add_theme_constant_override(
		"margin_top", 24
	)

	$MarginContainer.add_theme_constant_override(
		"margin_bottom", 24
	)

	var main = $MarginContainer/MainVBox

	main.add_theme_constant_override("separation", 18)

	var top_bar = main.get_node("TopBar")
	var answers = main.get_node("AnswersVBox")

	top_bar.add_theme_constant_override(
		"separation", 14
	)

	answers.add_theme_constant_override(
		"separation", 14
	)


# ==========================================
# BACKGROUND
# ==========================================

func setup_background():
	$Background.color = COLOR_BG


# ==========================================
# HEADER
# ==========================================

func setup_header():
	var back = $MarginContainer/MainVBox/TopBar/BackButton
	var level = $MarginContainer/MainVBox/TopBar/LevelLabel
	var score_label = $MarginContainer/MainVBox/TopBar/ScoreLabel

	back.text = "Kembali"
	back.custom_minimum_size = Vector2(76, 58)

	style_button(back, COLOR_WHITE, COLOR_DARK)

	back.add_theme_font_size_override("font_size", 18)

	level.text = "LEVEL MUDAH"
	level.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	level.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	level.add_theme_color_override(
		"font_color", COLOR_PRIMARY
	)

	level.add_theme_font_size_override("font_size", 19)

	score_label.text = "Skor: 0"

	score_label.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	score_label.add_theme_font_size_override("font_size", 19)


# ==========================================
# PERTANYAAN DAN PROGRESS
# ==========================================

func setup_question():
	var progress = $MarginContainer/MainVBox/ProgressLabel
	var bar = $MarginContainer/MainVBox/ProgressBar
	var timer = $MarginContainer/MainVBox/TimerLabel

	var panel = $MarginContainer/MainVBox/QuestionPanel
	var question = $MarginContainer/MainVBox/QuestionPanel/QuestionLabel

	# Progress label
	progress.text = "Soal 1 / 10"

	progress.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	progress.add_theme_font_size_override("font_size", 19)

	# Progress bar
	bar.min_value = 0
	bar.max_value = questions.size()
	bar.value = 0
	bar.show_percentage = false
	bar.custom_minimum_size = Vector2(0, 16)

	# Timer
	timer.text = "⏱ 20s"
	timer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	timer.custom_minimum_size = Vector2(0, 42)

	timer.add_theme_color_override(
		"font_color", COLOR_PRIMARY
	)

	timer.add_theme_font_size_override("font_size", 27)

	# Question panel
	panel.custom_minimum_size = Vector2(0, 190)

	panel.add_theme_stylebox_override(
		"panel",
		create_style(COLOR_WHITE, 18, COLOR_BORDER)
	)

	# Question text
	question.text = ""

	question.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	question.vertical_alignment = VERTICAL_ALIGNMENT_CENTER

	question.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	question.add_theme_font_size_override("font_size", 25)

	question.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART


# ==========================================
# TOMBOL JAWABAN
# ==========================================

func setup_answers():
	answer_buttons = [
		$MarginContainer/MainVBox/AnswersVBox/AnswerA,
		$MarginContainer/MainVBox/AnswersVBox/AnswerB,
		$MarginContainer/MainVBox/AnswersVBox/AnswerC,
		$MarginContainer/MainVBox/AnswersVBox/AnswerD
	]

	for button in answer_buttons:
		button.custom_minimum_size = Vector2(0, 78)

		button.size_flags_horizontal = (
			Control.SIZE_EXPAND_FILL
		)

		button.add_theme_font_size_override(
			"font_size", 19
		)

		button.autowrap_mode = (
			TextServer.AUTOWRAP_WORD_SMART
		)

		button.alignment = HORIZONTAL_ALIGNMENT_LEFT

		style_button(button, COLOR_WHITE, COLOR_DARK)


# ==========================================
# TOMBOL BANTUAN
# ==========================================

func setup_help_button():
	var help = $MarginContainer/MainVBox/HelpButton

	help.text = "Bantuan"
	help.custom_minimum_size = Vector2(0, 66)

	style_button(help, COLOR_PRIMARY, COLOR_WHITE)

	help.add_theme_font_size_override("font_size", 20)


# ==========================================
# KONEKSI TOMBOL
# ==========================================

func connect_buttons():
	$MarginContainer/MainVBox/TopBar/BackButton.pressed.connect(
		_on_back_button_pressed
	)

	for i in range(answer_buttons.size()):
		answer_buttons[i].pressed.connect(
			_on_answer_button_pressed.bind(i)
		)

	$MarginContainer/MainVBox/HelpButton.pressed.connect(
		_on_help_button_pressed
	)


# ==========================================
# MEMUAT PERTANYAAN
# ==========================================

func load_question():
	if current_question_index >= questions.size():
		finish_game()
		return

	is_answered = false
	is_help_used = false
	time_left = QUESTION_TIME

	var data = questions[current_question_index]

	$MarginContainer/MainVBox/QuestionPanel/QuestionLabel.text = (
		data["question"]
	)

	$MarginContainer/MainVBox/ProgressLabel.text = (
		"Soal %d / %d" % [
			current_question_index + 1,
			questions.size()
		]
	)

	$MarginContainer/MainVBox/ProgressBar.value = (
		current_question_index + 1
	)

	$MarginContainer/MainVBox/TimerLabel.text = "⏱ 20s"

	$MarginContainer/MainVBox/TopBar/LevelLabel.text = (
		"LEVEL " + data["level"]
	)

	$MarginContainer/MainVBox/TopBar/ScoreLabel.text = (
		"Skor: " + str(score)
	)

	for i in range(answer_buttons.size()):
		var button = answer_buttons[i]

		button.text = "%s. %s" % [
			["A", "B", "C", "D"][i],
			data["answers"][i]
		]

		button.disabled = false
		button.visible = true
		button.modulate = COLOR_WHITE

		style_button(button, COLOR_WHITE, COLOR_DARK)

		button.add_theme_font_size_override(
			"font_size", 19
		)

	var help = $MarginContainer/MainVBox/HelpButton

	help.disabled = false
	help.text = "Bantuan"


# ==========================================
# JAWABAN PEMAIN
# ==========================================

func _on_answer_button_pressed(answer_index: int):
	SoundManager.play_click()
	submit_answer(answer_index)


func submit_answer(answer_index: int):
	if is_answered or game_finished:
		return

	is_answered = true

	var data = questions[current_question_index]
	var correct_answer = data["correct"]

	var help = $MarginContainer/MainVBox/HelpButton
	help.disabled = true

	for button in answer_buttons:
		button.disabled = true

	if answer_index == correct_answer:
		score += 10
		correct_answers += 1

		SoundManager.play_correct()

		answer_buttons[answer_index].text += "  ✓"

		style_button(
			answer_buttons[answer_index],
			COLOR_CORRECT,
			COLOR_DARK
		)

	else:
		wrong_answers += 1

		SoundManager.play_wrong()

		if answer_index >= 0:
			answer_buttons[answer_index].text += "  ✗"

			style_button(
				answer_buttons[answer_index],
				COLOR_WRONG,
				COLOR_DARK
			)

		answer_buttons[correct_answer].text += "  ✓"

		style_button(
			answer_buttons[correct_answer],
			COLOR_CORRECT,
			COLOR_DARK
		)

	$MarginContainer/MainVBox/TopBar/ScoreLabel.text = (
		"Skor: " + str(score)
	)

	if answer_index == -1:
		$MarginContainer/MainVBox/TimerLabel.text = "Waktu Habis!"
	elif answer_index == correct_answer:
		$MarginContainer/MainVBox/TimerLabel.text = "Benar!"
	else:
		$MarginContainer/MainVBox/TimerLabel.text = "Salah!"

	await get_tree().create_timer(ANSWER_DELAY).timeout

	if not game_finished:
		next_question()


# ==========================================
# PERTANYAAN BERIKUTNYA
# ==========================================

func next_question():
	current_question_index += 1
	load_question()


# ==========================================
# BANTUAN
# ==========================================

func _on_help_button_pressed():
	if is_answered or is_help_used:
		return

	SoundManager.play_click()

	is_help_used = true

	var correct_answer = questions[current_question_index]["correct"]

	var wrong_indices = []

	for i in range(answer_buttons.size()):
		if i != correct_answer:
			wrong_indices.append(i)

	wrong_indices.shuffle()

	for i in range(2):
		answer_buttons[wrong_indices[i]].visible = false

	var help = $MarginContainer/MainVBox/HelpButton

	help.text = "Bantuan sudah digunakan"
	help.disabled = true


# ==========================================
# SELESAI BERMAIN
# ==========================================

func finish_game():
	if game_finished:
		return

	game_finished = true
	is_answered = true

	SoundManager.play_complete()

	ResultScreen.final_score = score
	ResultScreen.correct_answers = correct_answers
	ResultScreen.wrong_answers = wrong_answers

	get_tree().change_scene_to_file(
		"res://scenes/result.tscn"
	)


# ==========================================
# KEMBALI KE MENU
# ==========================================

func _on_back_button_pressed():
	SoundManager.play_click()

	game_finished = true

	get_tree().change_scene_to_file(
		"res://scenes/main_menu.tscn"
	)


# ==========================================
# STYLE TOMBOL
# ==========================================

func style_button(button: Button, bg: Color, fg: Color):
	button.add_theme_stylebox_override(
		"normal",
		create_style(bg, 16, COLOR_BORDER)
	)

	button.add_theme_stylebox_override(
		"hover",
		create_style(bg.lightened(0.08), 16, COLOR_BORDER)
	)

	button.add_theme_stylebox_override(
		"pressed",
		create_style(bg.darkened(0.08), 16, COLOR_BORDER)
	)

	button.add_theme_stylebox_override(
		"disabled",
		create_style(bg, 16, COLOR_BORDER)
	)

	button.add_theme_stylebox_override(
		"focus",
		StyleBoxEmpty.new()
	)

	button.add_theme_color_override("font_color", fg)
	button.add_theme_color_override("font_hover_color", fg)
	button.add_theme_color_override("font_pressed_color", fg)
	button.add_theme_color_override("font_disabled_color", COLOR_MUTED)


# ==========================================
# STYLE PANEL DAN TOMBOL
# ==========================================

func create_style(
	bg: Color,
	corner: int,
	border_color: Color
) -> StyleBoxFlat:

	var style = StyleBoxFlat.new()

	style.bg_color = bg
	style.set_corner_radius_all(corner)
	style.set_border_width_all(1)
	style.border_color = border_color

	style.content_margin_left = 20
	style.content_margin_right = 20
	style.content_margin_top = 16
	style.content_margin_bottom = 16

	return style
