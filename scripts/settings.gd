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
# REFERENSI NODE
# ==========================================

@onready var background: ColorRect = $Background

@onready var main_vbox: VBoxContainer = $MarginContainer/MainVBox

@onready var header: HBoxContainer = $MarginContainer/MainVBox/Header
@onready var back_button: Button = $MarginContainer/MainVBox/Header/BackButton
@onready var header_title: Label = $MarginContainer/MainVBox/Header/HeaderTitle

@onready var content_panel: PanelContainer = $MarginContainer/MainVBox/ContentPanel
@onready var content_vbox: VBoxContainer = $MarginContainer/MainVBox/ContentPanel/ContentVBox

@onready var description_label: Label = $MarginContainer/MainVBox/ContentPanel/ContentVBox/DescriptionLabel

@onready var sound_row: HBoxContainer = $MarginContainer/MainVBox/ContentPanel/ContentVBox/SoundRow
@onready var sound_label: Label = $MarginContainer/MainVBox/ContentPanel/ContentVBox/SoundRow/SoundLabel
@onready var sound_toggle: CheckBox = $MarginContainer/MainVBox/ContentPanel/ContentVBox/SoundRow/SoundToggle

@onready var volume_row: HBoxContainer = $MarginContainer/MainVBox/ContentPanel/ContentVBox/VolumeRow
@onready var volume_label: Label = $MarginContainer/MainVBox/ContentPanel/ContentVBox/VolumeRow/VolumeLabel
@onready var volume_slider: HSlider = $MarginContainer/MainVBox/ContentPanel/ContentVBox/VolumeRow/VolumeSlider
@onready var volume_value_label: Label = $MarginContainer/MainVBox/ContentPanel/ContentVBox/VolumeRow/VolumeValueLabel


# ==========================================
# INISIALISASI
# ==========================================

func _ready():
	setup_layout()
	setup_background()
	setup_header()
	setup_panel()
	setup_labels()
	setup_sound_toggle()
	setup_volume_slider()
	connect_signals()


# ==========================================
# LAYOUT
# ==========================================

func setup_layout():
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	background.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	background.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var margin = $MarginContainer

	margin.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 28)
	margin.add_theme_constant_override("margin_bottom", 28)

	main_vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	main_vbox.size_flags_vertical = Control.SIZE_EXPAND_FILL

	main_vbox.add_theme_constant_override(
		"separation", 24
	)

	header.custom_minimum_size = Vector2(0, 64)

	content_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	content_vbox.add_theme_constant_override(
		"separation", 24
	)


# ==========================================
# BACKGROUND
# ==========================================

func setup_background():
	background.color = COLOR_BG


# ==========================================
# HEADER
# ==========================================

func setup_header():
	header_title.text = "Pengaturan"

	header_title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	header_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	header_title.add_theme_color_override(
		"font_color", COLOR_DARK
	)

	header_title.add_theme_font_size_override(
		"font_size", 30
	)

	back_button.text = "Kembali"
	back_button.custom_minimum_size = Vector2(76, 58)

	style_button(back_button, COLOR_WHITE, COLOR_DARK)


# ==========================================
# CONTENT PANEL
# ==========================================

func setup_panel():
	content_panel.add_theme_stylebox_override(
		"panel",
		create_style(COLOR_WHITE, 18, COLOR_BORDER)
	)


# ==========================================
# LABEL
# ==========================================

func setup_labels():
	description_label.text = "Atur efek suara permainan sesuai keinginanmu."

	description_label.add_theme_color_override(
		"font_color", COLOR_MUTED
	)

	description_label.add_theme_font_size_override(
		"font_size", 18
	)

	description_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	sound_label.text = "Efek Suara"

	style_label(sound_label, COLOR_DARK, 20)

	sound_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	volume_label.text = "Volume"

	style_label(volume_label, COLOR_DARK, 20)

	volume_value_label.add_theme_color_override(
		"font_color", COLOR_PRIMARY
	)

	volume_value_label.add_theme_font_size_override(
		"font_size", 18
	)

	volume_value_label.custom_minimum_size = Vector2(55, 0)

	volume_value_label.horizontal_alignment = (
		HORIZONTAL_ALIGNMENT_RIGHT
	)

	sound_row.add_theme_constant_override(
		"separation", 16
	)

	volume_row.add_theme_constant_override(
		"separation", 14
	)


# ==========================================
# SOUND TOGGLE
# ==========================================

func setup_sound_toggle():
	sound_toggle.button_pressed = SoundManager.sound_enabled

	sound_toggle.custom_minimum_size = Vector2(120, 54)

	sound_toggle.add_theme_font_size_override(
		"font_size", 18
	)

	update_sound_toggle_text(
		SoundManager.sound_enabled
	)


func update_sound_toggle_text(enabled: bool):
	sound_toggle.text = "Aktif" if enabled else "Nonaktif"


func _on_sound_toggled(enabled: bool):
	SoundManager.set_sound_enabled(enabled)

	update_sound_toggle_text(enabled)

	if enabled:
		SoundManager.play_click()


# ==========================================
# VOLUME SLIDER
# ==========================================

func setup_volume_slider():
	volume_slider.min_value = 0
	volume_slider.max_value = 100
	volume_slider.step = 1

	volume_slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	volume_slider.custom_minimum_size = Vector2(0, 36)

	volume_slider.value = SoundManager.sound_volume * 100.0

	update_volume_text(volume_slider.value)


func update_volume_text(value: float):
	volume_value_label.text = str(int(value)) + "%"


func _on_volume_changed(value: float):
	SoundManager.set_sound_volume(value / 100.0)

	update_volume_text(value)


# ==========================================
# SIGNAL
# ==========================================

func connect_signals():
	back_button.pressed.connect(_on_back_pressed)

	sound_toggle.toggled.connect(_on_sound_toggled)

	volume_slider.value_changed.connect(_on_volume_changed)


# ==========================================
# NAVIGASI
# ==========================================

func _on_back_pressed():
	SoundManager.play_click()

	get_tree().change_scene_to_file(
		"res://scenes/main_menu.tscn"
	)


# ==========================================
# UI STYLING
# ==========================================

func style_label(
	label: Label,
	color: Color,
	size: int
):
	label.add_theme_color_override(
		"font_color", color
	)

	label.add_theme_font_size_override(
		"font_size", size
	)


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
	style.content_margin_top = 20
	style.content_margin_bottom = 20

	return style
