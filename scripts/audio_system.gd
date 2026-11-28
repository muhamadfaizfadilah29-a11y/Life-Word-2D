
extends Node

var music_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer

var music_enabled: bool = true
var sfx_enabled: bool = true
var music_volume: float = 0.7
var sfx_volume: float = 0.8

func _ready() -> void:
    music_player = AudioStreamPlayer.new()
    music_player.name = "MusicPlayer"
    music_player.volume_db = linear_to_db(music_volume)
    add_child(music_player)

    sfx_player = AudioStreamPlayer.new()
    sfx_player.name = "SFXPlayer"
    sfx_player.volume_db = linear_to_db(sfx_volume)
    add_child(sfx_player)

func play_music(stream: AudioStream) -> void:
    if not music_enabled or stream == null:
        return

    music_player.stream = stream
    music_player.play()

func stop_music() -> void:
    music_player.stop()

func set_music_enabled(enabled: bool) -> void:
    music_enabled = enabled
    music_player.stream_paused = not enabled

func set_sfx_enabled(enabled: bool) -> void:
    sfx_enabled = enabled

func play_sfx(stream: AudioStream) -> void:
    if not sfx_enabled or stream == null:
        return

    sfx_player.stream = stream
    sfx_player.play()

func set_music_volume(value: float) -> void:
    music_volume = clampf(value, 0.0, 1.0)
    music_player.volume_db = linear_to_db(maxf(music_volume, 0.001))

func set_sfx_volume(value: float) -> void:
    sfx_volume = clampf(value, 0.0, 1.0)
    sfx_player.volume_db = linear_to_db(maxf(sfx_volume, 0.001))
