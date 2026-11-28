
extends Node

signal needs_changed(energy: int, hunger: int, cleanliness: int)

var energy: int = 100
var hunger: int = 100
var cleanliness: int = 100

var tick_timer: float = 0.0
var tick_interval: float = 30.0

func _process(delta: float) -> void:
    tick_timer += delta

    if tick_timer >= tick_interval:
        tick_timer = 0.0
        decrease_needs()

func decrease_needs() -> void:
    energy = maxi(0, energy - 2)
    hunger = maxi(0, hunger - 3)
    cleanliness = maxi(0, cleanliness - 2)
    emit_needs_changed()

func eat() -> void:
    hunger = mini(100, hunger + 25)
    energy = mini(100, energy + 5)
    emit_needs_changed()

func sleep() -> void:
    energy = mini(100, energy + 40)
    hunger = maxi(0, hunger - 10)
    emit_needs_changed()

func shower() -> void:
    cleanliness = 100
    emit_needs_changed()

func rest() -> void:
    energy = mini(100, energy + 20)
    emit_needs_changed()

func emit_needs_changed() -> void:
    needs_changed.emit(energy, hunger, cleanliness)
