extends Control

# ==========================================
# WARNA TEMA TECHQUEST
# ==========================================

const COLOR_BG = Color("#F1F5F9")
const COLOR_PRIMARY = Color("#2563EB")
const COLOR_DARK = Color("#1E293B")
const COLOR_MUTED = Color("#64748B")

const LOGO_PATH = "res://assets/images/techquest_icon.png"
const MAIN_MENU_PATH = "res://scenes/main_menu.tscn"


# ==========================================
# REFERENSI NODE
# ==========================================

@onready var background: ColorRect = $Background

@onready var center_container: CenterContainer = $CenterContainer
@onready var main_vbox: VBoxContainer = $CenterContainer/MainVBox

@onready var logo: TextureRect = $CenterContainer/MainVBox/Logo
@onready var title_label: Label = $CenterContainer/MainVBox/TitleLabel
@onready var subtitle_label: Label = $CenterContainer/MainVBox/SubtitleLabel
@onready var loading_label: Label = $CenterContainer/MainVBox/LoadingLabel


# ==========================================
# INISIALISASI
# ==========================================

func _ready():
	setup_layout()
	setup_background()
	setup_logo()
	setup_labels()

	await play_splash_animation()


# ==========================================
# LAYOUT
# ==========================================

func setup_layout():
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	background.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	center_container.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	main_vbox.add_theme_constant_override(
		"separation", 18
	)

	logo.custom_minimum_size = Vector2(220, 220)

	logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE

	logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

	title_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	subtitle_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	loading_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL


# ==========================================
# BACKGROUND
# ==========================================

func setup_background():
	background.color = COLOR_BG

	background.mouse_filter = Control.MOUSE_FILTER_IGNORE


# ==========================================
# LOGO
# ==========================================

func setup_logo():
	if ResourceLoader.exists(LOGO_PATH):
		logo.texture = load(LOGO_PATH)
	else:
		push_error(
			"Logo TechQuest tidak ditemukan: " + LOGO_PATH
		)


# ==========================================
# LABEL
# ==========================================

func setup_labels():
	title_label.text = "TechQuest"

	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	title_label.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	title_label.add_theme_font_size_override(
		"font_size", 48
	)


	subtitle_label.text = "Jelajahi Teknologi, Uji Pengetahuanmu"

	subtitle_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	subtitle_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	subtitle_label.add_theme_color_override(
		"font_color", COLOR_MUTED
	)

	subtitle_label.add_theme_font_size_override(
		"font_size", 18
	)


	loading_label.text = "Memuat..."

	loading_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	loading_label.add_theme_color_override(
		"font_color", COLOR_PRIMARY
	)

	loading_label.add_theme_font_size_override(
		"font_size", 17
	)


# ==========================================
# SPLASH ANIMATION
# ==========================================

func play_splash_animation():
	main_vbox.modulate.a = 0.0

	# FADE IN
	var fade_in = create_tween()

	fade_in.tween_property(
		main_vbox,
		"modulate:a",
		1.0,
		1.0
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	await fade_in.finished


	# TAMPILKAN SPLASH SCREEN
	await get_tree().create_timer(2.0).timeout


	# FADE OUT
	var fade_out = create_tween()

	fade_out.tween_property(
		main_vbox,
		"modulate:a",
		0.0,
		0.6
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)

	await fade_out.finished


	# PINDAH KE MAIN MENU
	get_tree().change_scene_to_file(
		MAIN_MENU_PATH
	)
