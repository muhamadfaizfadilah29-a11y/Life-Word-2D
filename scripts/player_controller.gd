
extends Node

var player: Node2D
var joystick: Control
var move_speed: float = 220.0

func set_player(target: Node2D) -> void:
    player = target

func set_joystick(target: Control) -> void:
    joystick = target

func _process(delta: float) -> void:
    if not is_instance_valid(player):
        return

    var direction := Input.get_vector(
        "ui_left",
        "ui_right",
        "ui_up",
        "ui_down"
    )

    if is_instance_valid(joystick):
        if joystick.direction.length() > 0.1:
            direction = joystick.direction

    if direction.length() > 0.1:
        player.position += direction.normalized() * move_speed * delta

    var screen_size := get_viewport().get_visible_rect().size

    player.position.x = clampf(player.position.x, 40.0, screen_size.x - 40.0)
    player.position.y = clampf(player.position.y, 250.0, screen_size.y - 60.0)
