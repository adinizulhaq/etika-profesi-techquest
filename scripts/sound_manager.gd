extends Node

# ==========================================
# SOUND SETTINGS
# ==========================================

var sound_enabled: bool = true
var sound_volume: float = 0.8

const SETTINGS_PATH = "user://techquest_settings.cfg"


# ==========================================
# AUDIO PLAYERS
# ==========================================

var click_player: AudioStreamPlayer
var correct_player: AudioStreamPlayer
var wrong_player: AudioStreamPlayer
var complete_player: AudioStreamPlayer


func _ready():
	load_settings()
	create_audio_players()
	apply_sound_settings()


# ==========================================
# CREATE AUDIO PLAYERS
# ==========================================

func create_audio_players():
	click_player = create_player(
		"res://assets/sounds/click.wav"
	)

	correct_player = create_player(
		"res://assets/sounds/correct.wav"
	)

	wrong_player = create_player(
		"res://assets/sounds/wrong.wav"
	)

	complete_player = create_player(
		"res://assets/sounds/complete.wav"
	)


func create_player(path: String) -> AudioStreamPlayer:
	var player = AudioStreamPlayer.new()

	player.stream = load(path)
	add_child(player)

	return player


# ==========================================
# LOAD AND SAVE SETTINGS
# ==========================================

func load_settings():
	var config = ConfigFile.new()
	var error = config.load(SETTINGS_PATH)

	if error == OK:
		sound_enabled = config.get_value(
			"audio", "sound_enabled", true
		)

		sound_volume = config.get_value(
			"audio", "sound_volume", 0.8
		)

	sound_volume = clampf(sound_volume, 0.0, 1.0)


func save_settings():
	var config = ConfigFile.new()

	config.set_value(
		"audio", "sound_enabled", sound_enabled
	)

	config.set_value(
		"audio", "sound_volume", sound_volume
	)

	var error = config.save(SETTINGS_PATH)

	if error != OK:
		push_error("Gagal menyimpan pengaturan suara.")


# ==========================================
# UPDATE SOUND SETTINGS
# ==========================================

func set_sound_enabled(enabled: bool):
	sound_enabled = enabled

	apply_sound_settings()
	save_settings()


func set_sound_volume(value: float):
	sound_volume = clampf(value, 0.0, 1.0)

	apply_sound_settings()
	save_settings()


func apply_sound_settings():
	var volume_db = -80.0

	if sound_enabled and sound_volume > 0.0:
		volume_db = linear_to_db(sound_volume)

	for player in [
		click_player,
		correct_player,
		wrong_player,
		complete_player
	]:
		if player != null:
			player.volume_db = volume_db


# ==========================================
# PLAY SOUND EFFECTS
# ==========================================

func play_click():
	if sound_enabled:
		click_player.play()


func play_correct():
	if sound_enabled:
		correct_player.play()


func play_wrong():
	if sound_enabled:
		wrong_player.play()


func play_complete():
	if sound_enabled:
		complete_player.play()
