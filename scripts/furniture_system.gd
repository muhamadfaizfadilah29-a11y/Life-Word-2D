
extends Node

signal furniture_used(furniture_name: String, message: String)

var furniture_data: Dictionary = {
    "Tempat Tidur": {
        "action": "sleep",
        "message": "Kamu sedang beristirahat di tempat tidur."
    },
    "Kamar Mandi": {
        "action": "shower",
        "message": "Kamu sedang mandi."
    },
    "Kulkas": {
        "action": "eat",
        "message": "Kamu mengambil makanan dari kulkas."
    },
    "Sofa": {
        "action": "rest",
        "message": "Kamu sedang bersantai di sofa."
    },
    "Televisi": {
        "action": "watch",
        "message": "Kamu sedang menonton televisi."
    },
    "Meja Makan": {
        "action": "eat",
        "message": "Kamu sedang makan."
    }
}

func use_furniture(furniture_name: String) -> Dictionary:
    if not furniture_data.has(furniture_name):
        return {
            "success": false,
            "message": "Furnitur tidak ditemukan."
        }

    var furniture: Dictionary = furniture_data[furniture_name]
    var message: String = furniture["message"]

    furniture_used.emit(furniture_name, message)

    return {
        "success": true,
        "action": furniture["action"],
        "message": message
    }

func get_furniture_list() -> Array:
    return furniture_data.keys()
