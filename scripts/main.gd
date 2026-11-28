
extends Control

const GAME_TITLE = "LIFE WORD"

var selected_character: String = "Cowok"
var content: VBoxContainer
var time_label: Label
var needs_label: Label

func _ready() -> void:
    TimeSystem.time_changed.connect(_on_time_changed)
    TimeSystem.new_day_started.connect(_on_new_day)
    NeedsSystem.needs_changed.connect(_on_needs_changed)
    show_main_menu()

func clear_screen() -> void:
    for child in get_children():
        child.queue_free()

    time_label = null
    needs_label = null

func setup_layout() -> void:
    var background = ColorRect.new()
    background.color = VisualSystem.get_period_color(TimeSystem.get_period())
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    background.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(background)

    var room = Node2D.new()
    room.name = "RoomBackground"
    room.set_script(load("res://scripts/world_view.gd"))
    room.z_index = 1
    add_child(room)

    var center = CenterContainer.new()
    center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    center.mouse_filter = Control.MOUSE_FILTER_IGNORE
    center.z_index = 2
    add_child(center)

    content = VBoxContainer.new()
    content.custom_minimum_size = Vector2(500, 0)
    content.add_theme_constant_override("separation", 14)
    center.add_child(content)

func add_title(value: String) -> void:
    var label = Label.new()
    label.text = value
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    label.add_theme_font_size_override("font_size", 42)
    content.add_child(label)

func add_info(value: String) -> Label:
    var label = Label.new()
    label.text = value
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    label.add_theme_font_size_override("font_size", 19)
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    content.add_child(label)
    return label

func add_button(value: String, callback: Callable) -> void:
    var button = Button.new()
    button.text = value
    button.custom_minimum_size = Vector2(450, 55)
    button.add_theme_font_size_override("font_size", 20)
    button.pressed.connect(callback)
    content.add_child(button)

func show_main_menu() -> void:
    clear_screen()
    setup_layout()

    add_title(GAME_TITLE)
    add_info("A peaceful little life")
    add_info("Modern Anime Life Simulation")

    add_button("MULAI PERMAINAN", show_character_select)
    add_button("LANJUTKAN PERMAINAN", load_game)
    add_button("KELUAR", exit_game)

func show_character_select() -> void:
    clear_screen()
    setup_layout()

    add_title("PILIH KARAKTER")
    add_info("Pilih karakter untuk memulai kehidupanmu.")

    add_button("COWOK", func(): choose_character("Cowok"))
    add_button("CEWEK", func(): choose_character("Cewek"))
    add_button("KEMBALI", show_main_menu)

func choose_character(character: String) -> void:
    selected_character = character

    TimeSystem.set_time(7, 0)
    NeedsSystem.energy = 100
    NeedsSystem.hunger = 100
    NeedsSystem.cleanliness = 100

    ActivitySystem.reset_daily_activities()
    CalendarSystem.day = 1
    CalendarSystem.week_day_index = 0
    CalendarSystem.month_index = 0
    CalendarSystem.year = 2026

func enter_game() -> void:
    clear_screen()
    setup_layout()

    add_title("SELAMAT DATANG DI RUMAH")
    add_info("Karakter: " + selected_character)

    var character = Node2D.new()
    character.name = "PlayerCharacter"
    character.set_script(load("res://scripts/character.gd"))
    character.position = Vector2(640, 430)
    character.z_index = 1
    add_child(character)

    character.set_character(selected_character)

var joystick = Control.new()
joystick.name = "VirtualJoystick"
joystick.set_script(load("res://scripts/joystick.gd"))
joystick.position = Vector2(35, 520)
joystick.size = Vector2(160, 160)
joystick.z_index = 10
add_child(joystick)
controller.set_joystick(joystick)

    var controller = Node.new()
    controller.name = "PlayerController"
    controller.set_script(load("res://scripts/player_controller.gd"))
    add_child(controller)
    controller.set_player(character)

    time_label = add_info("")
    needs_label = add_info("")

    update_hud()

    add_button("MASUK RUMAH", show_home)
    add_button("OBJEKTIF HARIAN", show_objectives)
    add_button("KALENDER", show_calendar)
    add_button("SIMPAN PERMAINAN", save_game)
    add_button("MENU UTAMA", show_main_menu)

func update_hud() -> void:
    if is_instance_valid(time_label):
        time_label.text = "Hari %d | %s | %s" % [
            TimeSystem.current_day,
            TimeSystem.get_formatted_time(),
            TimeSystem.get_period()
        ]

    if is_instance_valid(needs_label):
        needs_label.text = "Energi: %d | Lapar: %d | Kebersihan: %d" % [
            NeedsSystem.energy,
            NeedsSystem.hunger,
            NeedsSystem.cleanliness
        ]

func _on_time_changed(hour: int, minute: int, period: String) -> void:
    update_hud()

    for child in get_children():
        if child is ColorRect:
            child.color = VisualSystem.get_period_color(period)

        if child.name == "RoomBackground":
            child.update_visuals()

func _on_needs_changed(energy: int, hunger: int, cleanliness: int) -> void:
    update_hud()

func _on_new_day(day: int) -> void:
    CalendarSystem.advance_day()
    ActivitySystem.reset_daily_activities()
    NotificationSystem.notify_new_day(day)

func show_home(message: String = "") -> void:
    clear_screen()
    setup_layout()

    add_title("RUMAHKU")
    add_info("Pilih furnitur untuk berinteraksi.")

    if message != "":
        add_info(message)

    add_button("TEMPAT TIDUR", func(): use_furniture("Tempat Tidur"))
    add_button("KAMAR MANDI", func(): use_furniture("Kamar Mandi"))
    add_button("KULKAS", func(): use_furniture("Kulkas"))
    add_button("SOFA", func(): use_furniture("Sofa"))
    add_button("TELEVISI", func(): use_furniture("Televisi"))
    add_button("MEJA MAKAN", func(): use_furniture("Meja Makan"))
    add_button("KEMBALI", enter_game)

func use_furniture(furniture_name: String) -> void:
    var result = FurnitureSystem.use_furniture(furniture_name)

    if not result.get("success", false):
        return

    match result.get("action", ""):
        "eat":
            NeedsSystem.eat()
        "sleep":
            NeedsSystem.sleep()
        "shower":
            NeedsSystem.shower()
        "rest":
            NeedsSystem.rest()

    show_home(result.get("message", ""))

func show_objectives() -> void:
    clear_screen()
    setup_layout()

    add_title("OBJEKTIF HARIAN")

    add_info(
        "Selesai: %d dari %d" % [
            ActivitySystem.get_completed_count(),
            ActivitySystem.get_total_count()
        ]
    )

    for activity in ActivitySystem.activities:
        var done = ActivitySystem.is_completed(activity)
        var button = Button.new()

        button.text = ("✓ " if done else "○ ") + activity
        button.custom_minimum_size = Vector2(450, 48)
        button.disabled = done
        content.add_child(button)

        button.pressed.connect(
            func(): complete_activity(activity)
        )

    add_button("KEMBALI", enter_game)

func complete_activity(activity: String) -> void:
    if ActivitySystem.complete_activity(activity):
        NotificationSystem.notify_activity(activity)

    show_objectives()

func show_calendar() -> void:
    clear_screen()
    setup_layout()

    add_title("KALENDER")
    add_info(CalendarSystem.get_calendar_text())
    add_info("Hari dalam permainan: %d" % TimeSystem.current_day)

    add_button("KEMBALI", enter_game)

func save_game() -> void:
    var data = {
        "character": selected_character,
        "hour": TimeSystem.current_hour,
        "minute": TimeSystem.current_minute,
        "game_day": TimeSystem.current_day,
        "calendar_day": CalendarSystem.day,
        "week_day": CalendarSystem.week_day_index,
        "month": CalendarSystem.month_index,
        "year": CalendarSystem.year,
        "energy": NeedsSystem.energy,
        "hunger": NeedsSystem.hunger,
        "cleanliness": NeedsSystem.cleanliness,
        "completed": ActivitySystem.completed_activities
    }

    if SaveSystem.save_data(data):
        NotificationSystem.notify_saved()
        enter_game()

func load_game() -> void:
    var data = SaveSystem.load_data()

    if data.is_empty():
        clear_screen()
        setup_layout()
        add_title("BELUM ADA DATA")
        add_info("Mulai permainan baru terlebih dahulu.")
        add_button("KEMBALI", show_main_menu)
        return

    selected_character = str(data.get("character", "Cowok"))

    TimeSystem.current_day = int(data.get("game_day", 1))
    TimeSystem.set_time(
        int(data.get("hour", 7)),
        int(data.get("minute", 0))
    )

    CalendarSystem.day = int(data.get("calendar_day", 1))
    CalendarSystem.week_day_index = int(data.get("week_day", 0))
    CalendarSystem.month_index = int(data.get("month", 0))
    CalendarSystem.year = int(data.get("year", 2026))

    NeedsSystem.energy = int(data.get("energy", 100))
    NeedsSystem.hunger = int(data.get("hunger", 100))
    NeedsSystem.cleanliness = int(data.get("cleanliness", 100))

    ActivitySystem.completed_activities.clear()

    for activity in data.get("completed", []):
        ActivitySystem.completed_activities.append(str(activity))

    enter_game()

func exit_game() -> void:
    get_tree().quit()
