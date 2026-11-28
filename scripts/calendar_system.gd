
extends Node

signal calendar_updated(day: int, week_day: String, month: String)

var day: int = 1
var week_day_index: int = 0
var month_index: int = 0
var year: int = 2026

var week_days: Array[String] = [
    "Senin",
    "Selasa",
    "Rabu",
    "Kamis",
    "Jumat",
    "Sabtu",
    "Minggu"
]

var months: Array[String] = [
    "Januari",
    "Februari",
    "Maret",
    "April",
    "Mei",
    "Juni",
    "Juli",
    "Agustus",
    "September",
    "Oktober",
    "November",
    "Desember"
]

func advance_day() -> void:
    day += 1
    week_day_index += 1

    if week_day_index >= 7:
        week_day_index = 0

    if day > get_days_in_month():
        day = 1
        month_index += 1

        if month_index >= 12:
            month_index = 0
            year += 1

    calendar_updated.emit(
        day,
        week_days[week_day_index],
        months[month_index]
    )

func get_days_in_month() -> int:
    if month_index in [3, 5, 8, 10]:
        return 30

    if month_index == 1:
        if year % 400 == 0 or (year % 4 == 0 and year % 100 != 0):
            return 29
        return 28

    return 31

func get_calendar_text() -> String:
    return "%s, %d %s %d" % [
        week_days[week_day_index],
        day,
        months[month_index],
        year
    ]
