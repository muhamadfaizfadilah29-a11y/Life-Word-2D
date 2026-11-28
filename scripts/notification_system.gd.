
extends Node

signal notification_received(message: String)

var notification_history: Array[String] = []
var max_history: int = 20

func show_notification(message: String) -> void:
    if message.strip_edges().is_empty():
        return

    notification_history.append(message)

    if notification_history.size() > max_history:
        notification_history.pop_front()

    notification_received.emit(message)

func notify_activity(activity_name: String) -> void:
    show_notification("Aktivitas selesai: " + activity_name)

func notify_new_day(day: int) -> void:
    show_notification("Hari baru dimulai! Hari ke-" + str(day))

func notify_saved() -> void:
    show_notification("Permainan berhasil disimpan.")

func get_history() -> Array[String]:
    return notification_history.duplicate()

func clear_history() -> void:
    notification_history.clear()
