
extends Node

signal screen_changed(screen_name: String)

var current_screen: String = "main_menu"

var available_screens: Array[String] = [
    "main_menu",
    "character_select",
    "home",
    "activities",
    "settings",
    "calendar"
]

func change_screen(screen_name: String) -> bool:
    if not available_screens.has(screen_name):
        push_warning("Layar tidak ditemukan: " + screen_name)
        return false

    current_screen = screen_name
    screen_changed.emit(current_screen)
    return true

func get_current_screen() -> String:
    return current_screen

func return_to_main_menu() -> void:
    change_screen("main_menu")

func open_home() -> void:
    change_screen("home")

func open_activities() -> void:
    change_screen("activities")

func open_settings() -> void:
    change_screen("settings")

func open_calendar() -> void:
    change_screen("calendar")
