
extends Node

var music_enabled: bool = true
var sound_enabled: bool = true
var vibration_enabled: bool = true
var graphics_quality: String = "High"
var fullscreen_enabled: bool = false

func set_music(value: bool) -> void:
    music_enabled = value

func set_sound(value: bool) -> void:
    sound_enabled = value

func set_vibration(value: bool) -> void:
    vibration_enabled = value

func set_graphics_quality(value: String) -> void:
    if value in ["Low", "Medium", "High"]:
        graphics_quality = value

func set_fullscreen(value: bool) -> void:
    fullscreen_enabled = value

    if fullscreen_enabled:
        DisplayServer.window_set_mode(
            DisplayServer.WINDOW_MODE_FULLSCREEN
        )
    else:
        DisplayServer.window_set_mode(
            DisplayServer.WINDOW_MODE_WINDOWED
        )

func get_settings() -> Dictionary:
    return {
        "music": music_enabled,
        "sound": sound_enabled,
        "vibration": vibration_enabled,
        "graphics": graphics_quality,
        "fullscreen": fullscreen_enabled
    }
