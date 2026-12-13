extends Control

@export var stuff_screen_control : Control
@export var grid_container : GridContainer

var selected_things : Array = []

#==================================================================================================================================#

#check which are selected when quitting screen -> tell Inventory to make those show up
func _ready() -> void: 
	SignalBus.connect("selected_on", _check_selected.bind("on"))
	SignalBus.connect("selected_off", _check_selected.bind("off"))
	SignalBus.connect("going_to_screen", _send_items)


func _check_selected(slot, which_way: String) -> void:
	match which_way:
		"on":
			selected_things.append(slot)
			selected_things.sort()
		"off":
			selected_things.erase(slot)
			selected_things.sort()


func _send_items() -> void:
	SignalBus.emit_signal("put_stuff_in_inventory", selected_things)
	for thing in selected_things:
		if !selected_things.is_empty() and thing:
			if thing.amount_tag.text.trim_prefix("X").to_int() > 1:
				thing.amount_tag.text = str("X", thing.amount_tag.text.trim_prefix("X").to_int() -1)
				selected_things.erase(thing)
				continue
			
			thing.queue_free()
			selected_things.erase(thing)
