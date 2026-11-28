
extends Node

const SAVE_PATH = "user://life_word_save.json"

func save_data(data: Dictionary) -> bool:
    var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)

    if file == null:
        push_error("Gagal membuka file penyimpanan.")
        return false

    file.store_string(JSON.stringify(data))
    file.close()
    return true

func load_data() -> Dictionary:
    if not FileAccess.file_exists(SAVE_PATH):
        return {}

    var file = FileAccess.open(SAVE_PATH, FileAccess.READ)

    if file == null:
        push_error("Gagal membaca file penyimpanan.")
        return {}

    var content = file.get_as_text()
    file.close()

    var parsed = JSON.parse_string(content)

    if parsed is Dictionary:
        return parsed

    push_error("Data penyimpanan tidak valid.")
    return {}

func delete_save() -> bool:
    if not FileAccess.file_exists(SAVE_PATH):
        return true

    return DirAccess.remove_absolute(
        ProjectSettings.globalize_path(SAVE_PATH)
    ) == OK
