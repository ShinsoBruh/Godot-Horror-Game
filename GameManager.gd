extends Node

@export var chalice_item : Item
@export var chalices_to_win : int = 5
@onready var info_text : Label = get_node("InfoText")
@onready var win_screen = get_node("WinScreen")
@onready var lose_screen = get_node("LoseScreen")
@onready var inventory : Inventory = get_node("Player/Inventory")
var game_over : bool = false

func _ready():
	Engine.time_scale = 1
	GlobalSignals.on_give_player_item.connect(on_give_player_item)
	update_info_text()
	
func on_give_player_item(item : Item, amount : int):
	update_info_text()
	
	if inventory.get_number_of_item(chalice_item) == chalices_to_win:
		win_game()

func update_info_text():
	var current = inventory.get_number_of_item(chalice_item)
	info_text.text = "Find " + str(current) + "/" + str(chalices_to_win) + " Chalices"
	
func win_game():
	game_over = true
	win_screen.visible = true
	Engine.time_scale = 0
	
func lose_game():
	game_over = true
	lose_screen.visible = true
	Engine.time_scale = 0
	
func _process(delta: float) -> void:
	if game_over and Input.is_key_pressed(KEY_R):
		get_tree().reload_current_scene()
