
extends Node

signal activity_completed(activity_name: String)
signal activity_list_updated(completed_count: int, total_count: int)

var activities: Array[String] = [
    "Bangun tidur",
    "Rapikan tempat tidur",
    "Mandi",
    "Sarapan",
    "Bersantai",
    "Makan siang",
    "Menonton TV",
    "Makan malam",
    "Bersiap tidur"
]

var completed_activities: Array[String] = []

func complete_activity(activity_name: String) -> bool:
    if not activities.has(activity_name):
        return false

    if completed_activities.has(activity_name):
        return false

    completed_activities.append(activity_name)
    activity_completed.emit(activity_name)
    activity_list_updated.emit(
        completed_activities.size(),
        activities.size()
    )

    return true

func get_completed_count() -> int:
    return completed_activities.size()

func get_total_count() -> int:
    return activities.size()

func get_progress() -> float:
    if activities.is_empty():
        return 0.0

    return float(completed_activities.size()) / float(activities.size()) * 100.0

func reset_daily_activities() -> void:
    completed_activities.clear()
    activity_list_updated.emit(0, activities.size())

func is_completed(activity_name: String) -> bool:
    return completed_activities.has(activity_name)
