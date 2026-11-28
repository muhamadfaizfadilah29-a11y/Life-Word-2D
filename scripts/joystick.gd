
extends Control

var base_radius: float = 65.0
var knob_radius: float = 27.0

func _ready() -> void:
    custom_minimum_size = Vector2(160, 160)
    mouse_filter = Control.MOUSE_FILTER_IGNORE
    queue_redraw()

func _draw() -> void:
    var center := size / 2.0

    # Lingkaran dasar joystick
    draw_circle(
        center,
        base_radius,
        Color(0.12, 0.16, 0.23, 0.65)
    )

    # Garis luar
    draw_arc(
        center,
        base_radius,
        0.0,
        TAU,
        64,
        Color("#dce6f5", 0.8),
        4.0
    )

    # Tombol tengah
    draw_circle(
        center,
        knob_radius,
        Color("#e4edf8", 0.9)
    )

    draw_arc(
        center,
        knob_radius,
        0.0,
        TAU,
        48,
        Color("#ffffff"),
        3.0
    )

