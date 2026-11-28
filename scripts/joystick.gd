
extends Control

var base_radius: float = 65.0
var knob_radius: float = 27.0
var direction: Vector2 = Vector2.ZERO
var knob_offset: Vector2 = Vector2.ZERO
var active_touch: int = -1

func _ready() -> void:
    custom_minimum_size = Vector2(160, 160)
    size = Vector2(160, 160)
    mouse_filter = Control.MOUSE_FILTER_STOP
    queue_redraw()

func _gui_input(event: InputEvent) -> void:
    var center := size / 2.0

    if event is InputEventScreenTouch:
        if event.pressed and active_touch == -1:
            active_touch = event.index
            update_stick(event.position, center)
        elif not event.pressed and event.index == active_touch:
            reset_stick()

    elif event is InputEventScreenDrag:
        if event.index == active_touch:
            update_stick(event.position, center)

    elif event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT:
            if event.pressed:
                update_stick(event.position, center)
            else:
                reset_stick()

    elif event is InputEventMouseMotion:
        if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
            update_stick(event.position, center)

func update_stick(pointer: Vector2, center: Vector2) -> void:
    knob_offset = (pointer - center).limit_length(base_radius)
    direction = knob_offset / base_radius
    queue_redraw()

func reset_stick() -> void:
    active_touch = -1
    direction = Vector2.ZERO
    knob_offset = Vector2.ZERO
    queue_redraw()

func _draw() -> void:
    var center := size / 2.0

    draw_circle(center, base_radius, Color(0.12, 0.16, 0.23, 0.65))
    draw_arc(center, base_radius, 0.0, TAU, 64, Color("#dce6f5"), 4.0)
    draw_circle(center + knob_offset, knob_radius, Color("#e4edf8"))
    draw_arc(center + knob_offset, knob_radius, 0.0, TAU, 48, Color.WHITE, 3.0)
