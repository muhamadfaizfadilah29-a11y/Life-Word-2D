extends Node

var background_color := Color("#e8d8c5")
var wall_color := Color("#f1e5d5")
var floor_color := Color("#ad8060")
var window_color := Color("#91cce8")

var lighting_enabled: bool = true
var shadow_enabled: bool = true

func get_period_color(period: String) -> Color:
    match period:
        "PAGI":
            return Color("#fff0d5")
        "SIANG":
            return Color("#ffffff")
        "SORE":
            return Color("#ffc994")
        "MALAM":
            return Color("#53617f")
        _:
            return Color("#26334d")

func get_wall_color() -> Color:
    return wall_color

func get_floor_color() -> Color:
    return floor_color

func get_window_color() -> Color:
    return window_color

func set_lighting(enabled: bool) -> void:
    lighting_enabled = enabled

func set_shadows(enabled: bool) -> void:
    shadow_enabled = enabled
