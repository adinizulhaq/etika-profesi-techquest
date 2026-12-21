extends Control

# ==========================================
# WARNA TEMA TECHQUEST
# ==========================================

const COLOR_BG = Color("#F1F5F9")
const COLOR_PRIMARY = Color("#2563EB")
const COLOR_DARK = Color("#1E293B")
const COLOR_MUTED = Color("#64748B")
const COLOR_WHITE = Color("#FFFFFF")
const COLOR_BORDER = Color("#CBD5E1")


# ==========================================
# INISIALISASI
# ==========================================

func _ready():
	setup_layout()
	setup_background()
	setup_labels()
	setup_panel()
	setup_buttons()
	connect_buttons()


# ==========================================
# LAYOUT
# ==========================================

func setup_layout():
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	$Background.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	$CenterContainer.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	var container = $CenterContainer/VBoxContainer

	container.add_theme_constant_override("separation", 20)
	container.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	$CenterContainer/VBoxContainer/Spacer.custom_minimum_size = Vector2(0, 28)


# ==========================================
# BACKGROUND
# ==========================================

func setup_background():
	$Background.color = COLOR_BG


# ==========================================
# LABEL
# ==========================================

func setup_labels():
	var logo = $CenterContainer/VBoxContainer/LogoLabel
	var title = $CenterContainer/VBoxContainer/TitleLabel
	var subtitle = $CenterContainer/VBoxContainer/SubtitleLabel
	var version = $CenterContainer/VBoxContainer/VersionLabel

	# Logo
	logo.text = "⚡"
	logo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	logo.add_theme_font_size_override("font_size", 64)
	logo.custom_minimum_size = Vector2(0, 76)

	# Judul
	title.text = "TechQuest"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_color_override("font_color", COLOR_DARK)
	title.add_theme_font_size_override("font_size", 48)

	# Subtitle
	subtitle.text = "Jelajahi Teknologi, Uji Pengetahuanmu"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_color_override("font_color", COLOR_MUTED)
	subtitle.add_theme_font_size_override("font_size", 17)
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	# Versi
	version.text = "TECHQUEST v1.2"
	version.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	version.add_theme_color_override("font_color", COLOR_MUTED)
	version.add_theme_font_size_override("font_size", 13)


# ==========================================
# PANEL INFORMASI
# ==========================================

func setup_panel():
	var panel = $CenterContainer/VBoxContainer/InfoPanel
	var label = $CenterContainer/VBoxContainer/InfoPanel/InfoLabel

	panel.add_theme_stylebox_override(
		"panel",
		create_style(COLOR_WHITE, 18, COLOR_BORDER)
	)

	label.text = "10 Soal  •  3 Levels\nUji pengetahuanmu tentang teknologi!"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", COLOR_DARK)
	label.add_theme_font_size_override("font_size", 18)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	panel.custom_minimum_size = Vector2(0, 100)


# ==========================================
# TOMBOL
# ==========================================

func setup_buttons():
	var container = $CenterContainer/VBoxContainer

	var start = container.get_node("StartButton")
	var instruction = container.get_node("InstructionButton")
	var settings = container.get_node("SettingsButton")
	var exit_button = container.get_node("ExitButton")

	start.text = "Mulai Bermain"
	instruction.text = "Cara Bermain"
	settings.text = "Pengaturan"
	exit_button.text = "Keluar Permainan"

	for button in [start, instruction, settings, exit_button]:
		button.custom_minimum_size = Vector2(0, 68)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	style_button(start, COLOR_PRIMARY, COLOR_WHITE)
	style_button(instruction, COLOR_WHITE, COLOR_DARK)
	style_button(settings, COLOR_WHITE, COLOR_DARK)
	style_button(exit_button, COLOR_WHITE, COLOR_DARK)


# ==========================================
# KONEKSI TOMBOL
# ==========================================

func connect_buttons():
	var container = $CenterContainer/VBoxContainer

	container.get_node("StartButton").pressed.connect(
		_on_start_button_pressed
	)

	container.get_node("InstructionButton").pressed.connect(
		_on_instruction_button_pressed
	)

	container.get_node("SettingsButton").pressed.connect(
		_on_settings_button_pressed
	)

	container.get_node("ExitButton").pressed.connect(
		_on_exit_button_pressed
	)


# ==========================================
# NAVIGASI
# ==========================================

func _on_start_button_pressed():
	SoundManager.play_click()

	get_tree().change_scene_to_file(
		"res://scenes/gameplay.tscn"
	)


func _on_instruction_button_pressed():
	SoundManager.play_click()

	get_tree().change_scene_to_file(
		"res://scenes/instructions.tscn"
	)


func _on_settings_button_pressed():
	SoundManager.play_click()

	get_tree().change_scene_to_file(
		"res://scenes/settings.tscn"
	)


func _on_exit_button_pressed():
	SoundManager.play_click()
	get_tree().quit()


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
		"focus",
		StyleBoxEmpty.new()
	)

	button.add_theme_color_override("font_color", fg)
	button.add_theme_color_override("font_hover_color", fg)
	button.add_theme_color_override("font_pressed_color", fg)

	button.add_theme_font_size_override("font_size", 20)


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

	style.content_margin_left = 22
	style.content_margin_right = 22
	style.content_margin_top = 16
	style.content_margin_bottom = 16

	return style
