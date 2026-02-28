extends Control

@onready var icon_grid = $HBoxContainer/PanelContainer/LeftPanel/GridContainer
@onready var splash_art = $HBoxContainer/PanelContainer2/MiddlePanel
@onready var hero_name = $HBoxContainer/PanelContainer3/RightPanel/HeroName
@onready var description = $HBoxContainer/PanelContainer3/RightPanel/DescriptionLabel
@onready var skills_container = $HBoxContainer/PanelContainer3/RightPanel/AbilityLabel

var current_hero_index
var icon_dict = {}
var hero_database = 0



func _ready() -> void:
	load_hero_data()
	populate_grid()


func _on_hero_selected(index: String):
	if current_hero_index:
		icon_dict[current_hero_index]._pressed()
	current_hero_index = index
	update_hero_display(index)
	


func load_hero_data():
	var file = FileAccess.open("res://hero_data.json", FileAccess.READ_WRITE)
	if file == null:
		print("hero_data.json file not found")
		return
	
	var json_text = file.get_as_text()
	
	var json = JSON.new()
	var parse_result = json.parse(json_text)
	
	if parse_result != OK:
		print("Error parsing cards JSON: ", json.get_error_message())
		return
	
	hero_database = json.data
	
	
func populate_grid():
	for id in hero_database:
		var hero = hero_database[id]
		#var hero_icon = HeroIconScene.instantiate()
		var icon = load(hero["icon"])
		
		hero_icon.pressed.connect(_on_hero_selected.bind(id))
		
		icon_grid.add_child(hero_icon)
		hero_icon.set_icon(icon)
		icon_dict[id] = hero_icon
		

func update_hero_display(index):
	var hero = hero_database[index]
	splash_art.texture = load(hero["splash"])
	hero_name.text = hero["name"]
	description.text = hero["backstory"]
	
	skills_container.text = hero["ability"]["description"]


		
