
extends Node

signal time_changed(hour: int, minute: int, period: String)
signal new_day_started(day: int)

var current_hour: int = 7
var current_minute: int = 0
var current_day: int = 1

# 1 detik nyata = 5 menit waktu game
var seconds_per_game_minute: float = 0.2
var timer: float = 0.0

func _process(delta: float) -> void:
    timer += delta

    if timer >= seconds_per_game_minute:
        timer -= seconds_per_game_minute
        advance_time()

func advance_time() -> void:
    current_minute += 1

    if current_minute >= 60:
        current_minute = 0
        current_hour += 1

    if current_hour >= 24:
        current_hour = 0
        current_day += 1
        new_day_started.emit(current_day)

    time_changed.emit(
        current_hour,
        current_minute,
        get_period()
    )

func get_period() -> String:
    if current_hour >= 6 and current_hour < 11:
        return "PAGI"
    elif current_hour >= 11 and current_hour < 15:
        return "SIANG"
    elif current_hour >= 15 and current_hour < 18:
        return "SORE"
    elif current_hour >= 18:
        return "MALAM"
    else:
        return "MENJELANG PAGI"

func get_formatted_time() -> String:
    return "%02d:%02d" % [current_hour, current_minute]

func set_time(hour: int, minute: int) -> void:
    current_hour = clampi(hour, 0, 23)
    current_minute = clampi(minute, 0, 59)
    time_changed.emit(
        current_hour,
        current_minute,
        get_period()
    )
