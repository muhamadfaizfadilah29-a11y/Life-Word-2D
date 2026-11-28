
extends Node2D

func _draw() -> void:
    var screen_size := get_viewport_rect().size
    var wall_height := screen_size.y * 0.65

    # Dinding
    draw_rect(
        Rect2(Vector2.ZERO, Vector2(screen_size.x, wall_height)),
        Color("#e9d9c6")
    )

    # Lantai
    draw_rect(
        Rect2(
            Vector2(0, wall_height),
            Vector2(screen_size.x, screen_size.y - wall_height)
        ),
        Color("#ad8060")
    )

    # Garis lantai
    draw_line(
        Vector2(0, wall_height),
        Vector2(screen_size.x, wall_height),
        Color("#795b45"),
        5.0
    )

    # Jendela
    var window_rect := Rect2(
        screen_size.x * 0.10,
        screen_size.y * 0.12,
        screen_size.x * 0.25,
        screen_size.y * 0.30
    )

    draw_rect(window_rect, Color("#8bd4ef"))
    draw_rect(window_rect, Color.WHITE, false, 6.0)

    draw_line(
        Vector2(window_rect.position.x + window_rect.size.x / 2, window_rect.position.y),
        Vector2(window_rect.position.x + window_rect.size.x / 2, window_rect.end.y),
        Color.WHITE,
        5.0
    )

    draw_line(
        Vector2(window_rect.position.x, window_rect.position.y + window_rect.size.y / 2),
        Vector2(window_rect.end.x, window_rect.position.y + window_rect.size.y / 2),
        Color.WHITE,
        5.0
    )

    # Karpet
    draw_rect(
        Rect2(
            screen_size.x * 0.38,
            screen_size.y * 0.76,
            screen_size.x * 0.40,
            screen_size.y * 0.16
        ),
        Color("#d8a58b")
    )

    # Sofa
    draw_rect(
        Rect2(760, 350, 300, 95),
        Color("#668b9c")
    )
    draw_rect(
        Rect2(745, 330, 330, 45),
        Color("#83aebe")
    )
    draw_rect(
        Rect2(745, 375, 35, 75),
        Color("#526f7d")
    )
    draw_rect(
        Rect2(1025, 375, 35, 75),
        Color("#526f7d")
    )

    # Meja
    draw_rect(
        Rect2(430, 470, 210, 22),
        Color("#795239")
    )
    draw_rect(
        Rect2(445, 490, 15, 55),
        Color("#65452f")
    )
    draw_rect(
        Rect2(610, 490, 15, 55),
        Color("#65452f")
    )

    # Lemari
    draw_rect(
        Rect2(1050, 130, 130, 230),
        Color("#986d4e")
    )
    draw_rect(
        Rect2(1060, 140, 110, 210),
        Color("#bd9470")
    )
    draw_line(
        Vector2(1115, 140),
        Vector2(1115, 350),
        Color("#795239"),
        4.0
    )

func update_visuals() -> void:
    queue_redraw()

    # Efek pencahayaan berdasarkan waktu
    var period := TimeSystem.get_period()
    var light_color := Color(1, 1, 1, 0.0)

    match period:
        "PAGI":
            light_color = Color(1.0, 0.85, 0.60, 0.10)
        "SIANG":
            light_color = Color(1.0, 1.0, 0.90, 0.04)
        "SORE":
            light_color = Color(1.0, 0.55, 0.25, 0.18)
        "MALAM":
            light_color = Color(0.12, 0.16, 0.35, 0.30)
        _:
            light_color = Color(0.08, 0.12, 0.28, 0.35)

    draw_rect(
        Rect2(Vector2.ZERO, screen_size),
        light_color
    )
