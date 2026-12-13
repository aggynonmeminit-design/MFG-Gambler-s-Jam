extends Control

#go to stuff box -> select bullshit -> confirm go backing -> go back -> inventory comes down -> stuff is in inventory -> drag stuff into level 



@export var thing_slots_node    : HBoxContainer
@export var animation_player    : AnimationPlayer 
@export var bring_down_detector : Control

var inventory                   : Dictionary[String, Thing] = {}
@onready var things_slots       : Array = thing_slots_node.get_children()
@export var down : bool = false
var force_hide := false
#=======================================================================================#

func _ready() -> void:
	SignalBus.connect("put_stuff_in_inventory", _put_stuff_in_inventory)
	SignalBus.connect("change_selection_np_visibility", func():
		force_hide = true
		animation_player.play_backwards("Come_Over")
		await animation_player.animation_finished
		hide()
	)
	SignalBus.connect("going_to_screen", func(): 
		force_hide = false
		show()
	)
	SignalBus.connect("restart_level", func():
		force_hide = false
		_clear_inventory()
		show()
	)



func _put_stuff_in_inventory(stuffs: Array) -> void:
	var empty_slots := []
	for slot in things_slots:
		if slot.find_child("Marker").get_child_count() == 0:
			empty_slots.append(slot)
	
	if stuffs.size() > empty_slots.size():
		return
		
	for i in stuffs.size():
		var thing = stuffs[i].thing_to_instantiate.instantiate() if stuffs[i].thing_to_instantiate != null and is_instance_valid(stuffs[i]) else null
		if thing == null: return
		empty_slots[i].find_child("Marker").add_child(thing)
	
	animation_player.play("Come_Over")



func _clear_inventory():
	for i in things_slots:
		var marker = i.find_child("Marker")
		if marker.get_child_count() == 0:
			continue
		
		var thing = marker.get_child(0)
		things_slots.erase(thing)
		thing.queue_free()



func _insert_thing_to_entity_root_from_inventory(slot_id : int) -> void:
	if things_slots.size() <= slot_id:
		return
	
	var marker : Control = things_slots[slot_id].find_child("Marker")
	
	if marker.get_child_count() == 0:
		return
	
	var thing = marker.get_child(0)
	thing.reparent(Global.main_game.entity_root)


func _physics_process(delta: float) -> void:
	if !force_hide:
		if bring_down_detector.get_global_rect().has_point(get_global_mouse_position()) and !down:
			animation_player.play("Come_Over")
		elif !bring_down_detector.get_global_rect().has_point(get_global_mouse_position()) and down:
			animation_player.play_backwards("Come_Over")


func _on_slot_gui_input(event: InputEvent, slot_id: int) -> void:
	if event.is_action_pressed("Pick Up"):
		_insert_thing_to_entity_root_from_inventory(slot_id)
