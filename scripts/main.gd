
extends Control

const GAME_TITLE = "LIFE WORD"

var selected_character = ""
var game_started = false
var game_minutes = 420
var day_number = 1
var completed_objectives = []

var objectives = [
    "Bangun tidur",
    "Rapikan tempat tidur",
    "Mandi",
    "Sarapan",
    "Bersantai"
]

var main_container: VBoxContainer

func _ready():
    show_main_menu()

func clear_screen():
    for child in get_children():
        child.queue_free()

func create_label(text_value: String, font_size: int):
    var label = Label.new()
    label.text = text_value
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    label.add_theme_font_size_override("font_size", font_size)
    add_child(label)
    return label

func create_button(text_value: String, callback: Callable):
    var button = Button.new()
    button.text = text_value
    button.custom_minimum_size = Vector2(280, 65)
    button.add_theme_font_size_override("font_size", 22)
    button.pressed.connect(callback)
    add_child(button)
    return button

func show_main_menu():
    game_started = false
    clear_screen()

    create_label(GAME_TITLE, 60)
    create_label("A peaceful little life", 22)
    create_label("Modern Anime Life Simulation", 18)

    create_button("MULAI PERMAINAN", show_character_select)
    create_button("KELUAR", exit_game)

func show_character_select():
    clear_screen()

    create_label("PILIH KARAKTER", 42)
    create_button("COWOK", func(): choose_character("Cowok"))
    create_button("CEWEK", func(): choose_character("Cewek"))
    create_button("KEMBALI", show_main_menu)

func choose_character(character: String):
    selected_character = character
    completed_objectives.clear()
    game_minutes = 420
    day_number = 1
    show_loading_screen()

func show_loading_screen():
    clear_screen()

    create_label("LIFE WORD", 52)
    create_label("Menyiapkan rumahmu...", 25)

    var progress = ProgressBar.new()
    progress.custom_minimum_size = Vector2(350, 25)
    progress.max_value = 100
    progress.value = 100
    add_child(progress)

    await get_tree().create_timer(1.5).timeout

    enter_game()

func enter_game():
    game_started = true
    clear_screen()

    create_label("SELAMAT DATANG DI RUMAH", 34)
    create_label("Karakter: " + selected_character, 22)
    create_label("Hari: " + str(day_number), 20)

    create_button("INTERAKSI", interact)
    create_button("OBJEKTIF HARIAN", show_objectives)
    create_button("SIMPAN PERMAINAN", save_game)
    create_button("MENU UTAMA", show_main_menu)

func interact():
    create_label("Kamu sedang berada di rumah.", 20)

func show_objectives():
    clear_screen()

    create_label("OBJEKTIF HARIAN", 38)

    for objective in objectives:
        var button = Button.new()
        var done = completed_objectives.has(objective)

        button.text = ("✓ " if done else "○ ") + objective
        button.custom_minimum_size = Vector2(350, 55)
        button.disabled = done

        button.pressed.connect(
            func():
                complete_objective(objective)
        )

        add_child(button)

    create_button("KEMBALI", enter_game)

func complete_objective(objective: String):
    if not completed_objectives.has(objective):
        completed_objectives.append(objective)

    show_objectives()

func save_game():
    var data = {
        "character": selected_character,
        "minutes": game_minutes,
        "day": day_number,
        "completed": completed_objectives
    }

    var file = FileAccess.open(
        "user://life_word_save.json",
        FileAccess.WRITE
    )

    if file:
        file.store_string(JSON.stringify(data))
        file.close()

    create_label("PROGRES TERSIMPAN", 22)

func exit_game():
    get_tree().quit()
