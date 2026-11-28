
extends Node

signal animation_changed(animation_name: String)

var current_animation: String = "idle"

var available_animations: Array[String] = [
    "idle",
    "walk",
    "run",
    "sit",
    "sleep",
    "eat",
    "shower",
    "watch_tv"
]

func play_animation(animation_name: String) -> bool:
    if not available_animations.has(animation_name):
        push_warning("Animasi tidak ditemukan: " + animation_name)
        return false

    current_animation = animation_name
    animation_changed.emit(current_animation)
    return true

func get_current_animation() -> String:
    return current_animation

func stop_animation() -> void:
    current_animation = "idle"
    animation_changed.emit(current_animation)

func is_playing(animation_name: String) -> bool:
    return current_animation == animation_name
