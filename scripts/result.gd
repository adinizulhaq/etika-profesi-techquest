extends Control

class_name ResultScreen

# ==========================================
# DATA HASIL PERMAINAN
# ==========================================

static var final_score: int = 0
static var correct_answers: int = 0
static var wrong_answers: int = 0


# ==========================================
# WARNA TEMA TECHQUEST
# ==========================================

const COLOR_BG = Color("#F1F5F9")
const COLOR_PRIMARY = Color("#2563EB")
const COLOR_DARK = Color("#1E293B")
const COLOR_MUTED = Color("#64748B")
const COLOR_WHITE = Color("#FFFFFF")
const COLOR_BORDER = Color("#CBD5E1")
const COLOR_CORRECT = Color("#16A34A")
const COLOR_WRONG = Color("#DC2626")


# ==========================================
# REFERENSI NODE
# ==========================================

@onready var background: ColorRect = $Background
@onready var main_vbox: VBoxContainer = $CenterContainer/MainVBox

@onready var result_icon: Label = $CenterContainer/MainVBox/ResultIcon
@onready var title_label: Label = $CenterContainer/MainVBox/TitleLabel
@onready var subtitle_label: Label = $CenterContainer/MainVBox/SubtitleLabel

@onready var score_panel: PanelContainer = $CenterContainer/MainVBox/ScorePanel
@onready var score_label: Label = $CenterContainer/MainVBox/ScorePanel/ScoreLabel

@onready var correct_label: Label = $CenterContainer/MainVBox/ResultDetails/CorrectLabel
@onready var wrong_label: Label = $CenterContainer/MainVBox/ResultDetails/WrongLabel

@onready var message_label: Label = $CenterContainer/MainVBox/MessageLabel

@onready var play_again_button: Button = $CenterContainer/MainVBox/PlayAgainButton
@onready var menu_button: Button = $CenterContainer/MainVBox/MenuButton


# ==========================================
# INISIALISASI
# ==========================================

func _ready():
	setup_layout()
	setup_background()
	setup_labels()
	setup_score_panel()
	setup_buttons()
	display_result()
	connect_buttons()


# ==========================================
# LAYOUT
# ==========================================

func setup_layout():
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	background.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	main_vbox.add_theme_constant_override(
		"separation", 20
	)

	for node in [
		result_icon,
		title_label,
		subtitle_label,
		score_label,
		correct_label,
		wrong_label,
		message_label
	]:
		node.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER


# ==========================================
# BACKGROUND
# ==========================================

func setup_background():
	background.color = COLOR_BG


# ==========================================
# LABEL DAN TEKS
# ==========================================

func setup_labels():
	result_icon.add_theme_font_size_override(
		"font_size", 76
	)

	title_label.text = "Hasil Permainan"

	title_label.add_theme_font_size_override(
		"font_size", 34
	)

	title_label.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	subtitle_label.text = "Kamu telah menyelesaikan TechQuest!"

	subtitle_label.add_theme_font_size_override(
		"font_size", 17
	)

	subtitle_label.add_theme_color_override(
		"font_color", COLOR_MUTED
	)

	subtitle_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	score_label.add_theme_font_size_override(
		"font_size", 44
	)

	score_label.add_theme_color_override(
		"font_color", COLOR_PRIMARY
	)

	correct_label.add_theme_font_size_override(
		"font_size", 19
	)

	correct_label.add_theme_color_override(
		"font_color", COLOR_CORRECT
	)

	wrong_label.add_theme_font_size_override(
		"font_size", 19
	)

	wrong_label.add_theme_color_override(
		"font_color", COLOR_WRONG
	)

	message_label.add_theme_font_size_override(
		"font_size", 17
	)

	message_label.add_theme_color_override(
		"font_color", COLOR_MUTED
	)

	message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART


# ==========================================
# PANEL SKOR
# ==========================================

func setup_score_panel():
	score_panel.custom_minimum_size = Vector2(0, 120)

	var panel_style = StyleBoxFlat.new()

	panel_style.bg_color = COLOR_WHITE
	panel_style.border_color = COLOR_BORDER

	panel_style.set_border_width_all(1)
	panel_style.set_corner_radius_all(18)

	panel_style.content_margin_left = 24
	panel_style.content_margin_right = 24
	panel_style.content_margin_top = 24
	panel_style.content_margin_bottom = 24

	score_panel.add_theme_stylebox_override(
		"panel", panel_style
	)


# ==========================================
# TOMBOL
# ==========================================

func setup_buttons():
	play_again_button.custom_minimum_size = Vector2(0, 64)
	menu_button.custom_minimum_size = Vector2(0, 64)

	play_again_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	play_again_button.text = "Main Lagi"
	menu_button.text = "Kembali ke Menu"

	style_button(play_again_button, COLOR_PRIMARY)
	style_button(menu_button, COLOR_WHITE, true)


func style_button(
	button: Button,
	color: Color,
	outlined: bool = false
):
	var normal = StyleBoxFlat.new()

	normal.bg_color = COLOR_WHITE if outlined else color
	normal.border_color = COLOR_BORDER if outlined else color

	normal.set_border_width_all(1)
	normal.set_corner_radius_all(14)

	normal.content_margin_left = 20
	normal.content_margin_right = 20
	normal.content_margin_top = 14
	normal.content_margin_bottom = 14

	var hover = normal.duplicate()

	hover.bg_color = (
		Color("#EFF6FF") if outlined
		else Color("#1D4ED8")
	)

	var pressed = normal.duplicate()

	pressed.bg_color = (
		Color("#DBEAFE") if outlined
		else Color("#1E40AF")
	)

	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)

	button.add_theme_color_override(
		"font_color",
		COLOR_PRIMARY if outlined else COLOR_WHITE
	)

	button.add_theme_color_override(
		"font_hover_color",
		COLOR_PRIMARY if outlined else COLOR_WHITE
	)

	button.add_theme_color_override(
		"font_pressed_color",
		COLOR_PRIMARY if outlined else COLOR_WHITE
	)

	button.add_theme_font_size_override(
		"font_size", 20
	)


# ==========================================
# MENAMPILKAN HASIL
# ==========================================

func display_result():
	score_label.text = str(final_score) + " / 100"

	correct_label.text = (
		"Jawaban Benar: " + str(correct_answers)
	)

	wrong_label.text = (
		"Jawaban Salah: " + str(wrong_answers)
	)

	if final_score >= 80:
		result_icon.text = "🏆"
		message_label.text = (
			"Luar biasa! Pengetahuan teknologimu sangat baik!"
		)

	elif final_score >= 60:
		result_icon.text = "🌟"
		message_label.text = (
			"Bagus! Terus tingkatkan pengetahuanmu!"
		)

	else:
		result_icon.text = "💪"
		message_label.text = (
			"Jangan menyerah! Terus belajar dan coba lagi!"
		)


# ==========================================
# KONEKSI TOMBOL
# ==========================================

func connect_buttons():
	play_again_button.pressed.connect(
		_on_play_again_pressed
	)

	menu_button.pressed.connect(
		_on_menu_pressed
	)


# ==========================================
# MAIN LAGI
# ==========================================

func _on_play_again_pressed():
	SoundManager.play_click()

	get_tree().change_scene_to_file(
		"res://scenes/gameplay.tscn"
	)


# ==========================================
# KEMBALI KE MENU
# ==========================================

func _on_menu_pressed():
	SoundManager.play_click()

	get_tree().change_scene_to_file(
		"res://scenes/main_menu.tscn"
	)
