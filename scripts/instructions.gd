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
	setup_header()
	setup_content()
	setup_panels()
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

	main.add_theme_constant_override(
		"separation", 20
	)

	var scroll = main.get_node("ScrollContainer")

	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	var content = scroll.get_node("ContentVBox")

	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	content.add_theme_constant_override(
		"separation", 18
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
	var header = $MarginContainer/MainVBox/Header

	var back = header.get_node("BackButton")
	var title = header.get_node("HeaderTitle")

	back.text = "Kembali"
	back.custom_minimum_size = Vector2(76, 58)

	style_button(back, COLOR_WHITE, COLOR_DARK)

	title.text = "CARA BERMAIN"

	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	title.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	title.add_theme_font_size_override(
		"font_size", 26
	)


# ==========================================
# KONTEN PETUNJUK
# ==========================================

func setup_content():
	var content = $MarginContainer/MainVBox/ScrollContainer/ContentVBox

	var intro = content.get_node("IntroLabel")
	var how_to = content.get_node("HowToPlayPanel/HowToPlayLabel")
	var scoring = content.get_node("ScoringPanel/ScoringLabel")
	var features = content.get_node("FeaturesPanel/FeaturesLabel")

	# INTRO
	intro.text = "Selamat datang di TechQuest!\nUji pengetahuan Anda tentang teknologi melalui kuis yang menarik"

	intro.add_theme_color_override(
		"font_color", COLOR_MUTED
	)

	intro.add_theme_font_size_override(
		"font_size", 18
	)

	intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART


	# HOW TO PLAY
	how_to.text = "CARA BERMAIN\n\n1. Klik Mulai Bermain untuk memulai.\n2. Baca soal dengan teliti.\n3. Pilih satu dari empat jawaban yang tersedia.\n4. Jawab soal sebelum 20 detik.\n5. Lanjutkan jawab sepuluh pertanyaan hingga selesai."

	how_to.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	how_to.add_theme_font_size_override(
		"font_size", 18
	)

	how_to.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART


	# SCORING SYSTEM
	scoring.text = "SISTEM SKOR\n\n• Jawaban benar: +10 points.\n• Jawaban salah: 0 points.\n• Waktu habis: 0 points.\n\nSkor maksimal: 100 points."

	scoring.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	scoring.add_theme_font_size_override(
		"font_size", 18
	)

	scoring.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART


	# GAME FEATURES
	features.text = "FITUR GAME\n\n• 3 Level kesulitan: Mudah, Sedang, Sulit.\n• 20 Detik setiap pertanyaan.\n• Tombol bantuan menghapus dua jawaban salah.\n• Pemantauan skor dan hasil akhir."

	features.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	features.add_theme_font_size_override(
		"font_size", 18
	)

	features.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART


# ==========================================
# PANEL KONTEN
# ==========================================

func setup_panels():
	var content = $MarginContainer/MainVBox/ScrollContainer/ContentVBox

	for panel_name in [
		"HowToPlayPanel",
		"ScoringPanel",
		"FeaturesPanel"
	]:
		var panel = content.get_node(panel_name)

		panel.add_theme_stylebox_override(
			"panel",
			create_style(
				COLOR_WHITE,
				16,
				COLOR_BORDER
			)
		)

		panel.custom_minimum_size = Vector2(0, 140)


# ==========================================
# TOMBOL KEMBALI
# ==========================================

func setup_buttons():
	var button = $MarginContainer/MainVBox/BackToMenuButton

	button.text = "Kembali ke Menu Utama"

	button.custom_minimum_size = Vector2(0, 66)

	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	style_button(button, COLOR_PRIMARY, COLOR_WHITE)


# ==========================================
# KONEKSI TOMBOL
# ==========================================

func connect_buttons():
	$MarginContainer/MainVBox/Header/BackButton.pressed.connect(
		_on_back_pressed
	)

	$MarginContainer/MainVBox/BackToMenuButton.pressed.connect(
		_on_back_pressed
	)


# ==========================================
# KEMBALI KE MENU
# ==========================================

func _on_back_pressed():
	SoundManager.play_click()

	get_tree().change_scene_to_file(
		"res://scenes/main_menu.tscn"
	)


# ==========================================
# STYLE TOMBOL
# ==========================================

func style_button(
	button: Button,
	bg: Color,
	fg: Color
):
	button.add_theme_stylebox_override(
		"normal",
		create_style(bg, 14, COLOR_BORDER)
	)

	button.add_theme_stylebox_override(
		"hover",
		create_style(
			bg.lightened(0.08),
			14,
			COLOR_BORDER
		)
	)

	button.add_theme_stylebox_override(
		"pressed",
		create_style(
			bg.darkened(0.08),
			14,
			COLOR_BORDER
		)
	)

	button.add_theme_stylebox_override(
		"focus",
		StyleBoxEmpty.new()
	)

	button.add_theme_color_override("font_color", fg)
	button.add_theme_color_override("font_hover_color", fg)
	button.add_theme_color_override("font_pressed_color", fg)

	button.add_theme_font_size_override(
		"font_size", 20
	)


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
	style.content_margin_top = 18
	style.content_margin_bottom = 18

	return style
