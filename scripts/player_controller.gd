
extends Node

var player: Node2D
var move_speed: float = 220.0

var touch_active: bool = false
var touch_id: int = -1
var touch_origin: Vector2 = Vector2.ZERO
var touch_direction: Vector2 = Vector2.ZERO

func set_player(target: Node2D) -> void:
    player = target

func _process(delta: float) -> void:
    if not is_instance_valid(player):
        return

    var direction := Input.get_vector(
        "ui_left",
        "ui_right",
        "ui_up",
        "ui_down"
    )

    if touch_active:
        direction = touch_direction

    if direction.length() > 0.1:
        player.position += direction.normalized() * move_speed * delta

    var screen_size := get_viewport().get_visible_rect().size

    player.position.x = clampf(player.position.x, 40.0, screen_size.x - 40.0)
    player.position.y = clampf(player.position.y, 250.0, screen_size.y - 60.0)

func _input(event: InputEvent) -> void:
    var screen_width := get_viewport().get_visible_rect().size.x

    if event is InputEventScreenTouch:
        if event.pressed and event.position.x < screen_width * 0.5:
            touch_active = true
            touch_id = event.index
            touch_origin = event.position
            touch_direction = Vector2.ZERO
        elif not event.pressed and event.index == touch_id:
            touch_active = false
            touch_id = -1
            touch_direction = Vector2.ZERO

    elif event is InputEventScreenDrag:
        if touch_active and event.index == touch_id:
            var drag := event.position - touch_origin
            touch_direction = drag.limit_length(65.0) / 65.0

