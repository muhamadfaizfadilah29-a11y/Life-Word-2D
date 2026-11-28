
extends Node2D

var base_position: Vector2
var character_type: String = "Cowok"
var character_color: Color = Color("#4b83c4")

func _ready() -> void:
    base_position = position
    update_character()

func set_character(type: String) -> void:
    character_type = type
    update_character()

func update_character() -> void:
    if character_type == "Cewek":
        character_color = Color("#d979a9")
    else:
        character_color = Color("#4b83c4")

    queue_redraw()

var idle_timer: float = 0.0
var idle_offset: float = 0.0

func _process(delta: float) -> void:
    idle_timer += delta
    position.y = base_position.y + sin(idle_timer * 2.0) * 2.0

func _draw() -> void:
    # Bayangan kaki
    draw_circle(Vector2(0, 67), 24, Color("#000000", 0.18))

    # Kaki
    draw_rect(Rect2(-17, 38, 13, 27), Color("#303b59"))
    draw_rect(Rect2(4, 38, 13, 27), Color("#303b59"))

    # Sepatu
    draw_circle(Vector2(-10, 65), 8, Color("#eeeeee"))
    draw_circle(Vector2(11, 65), 8, Color("#eeeeee"))

    # Badan
    draw_colored_polygon(
        PackedVector2Array([
            Vector2(-21, -2),
            Vector2(21, -2),
            Vector2(25, 42),
            Vector2(-25, 42)
        ]),
        character_color
    )

    # Tangan
    draw_circle(Vector2(-25, 17), 8, Color("#ffdbb5"))
    draw_circle(Vector2(25, 17), 8, Color("#ffdbb5"))

    # Leher
    draw_rect(Rect2(-7, -12, 14, 13), Color("#ffdbb5"))

    # Kepala
    draw_circle(Vector2(0, -30), 27, Color("#ffdbb5"))

    # Rambut
    draw_circle(Vector2(0, -43), 25, Color("#38251e"))
    draw_rect(Rect2(-25, -43, 50, 15), Color("#38251e"))

    # Poni
    draw_colored_polygon(
        PackedVector2Array([
            Vector2(-23, -39),
            Vector2(-13, -53),
            Vector2(-3, -42),
            Vector2(8, -54),
            Vector2(24, -39),
            Vector2(18, -31),
            Vector2(-18, -31)
        ]),
        Color("#38251e")
    )

    # Mata
    draw_circle(Vector2(-10, -29), 4, Color("#292329"))
    draw_circle(Vector2(10, -29), 4, Color("#292329"))

    # Kilau mata
    draw_circle(Vector2(-11, -31), 1.5, Color.WHITE)
    draw_circle(Vector2(9, -31), 1.5, Color.WHITE)

    # Mulut
    draw_arc(
        Vector2(0, -19),
        5,
        0.2,
        PI - 0.2,
        12,
        Color("#a85d58"),
        1.5
    )
