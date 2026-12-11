extends Control

#go to stuff box -> select bullshit -> confirm go backing -> go back -> inventory comes down -> stuff is in inventory -> drag stuff into level 



@export var thing_slots_node    : HBoxContainer
@export var animation_player    : AnimationPlayer 
@export var bring_down_detector : Control

var inventory                   : Dictionary[String, Thing] = {}
@onready var things_slots       : Array = thing_slots_node.get_children()

#=======================================================================================#

func _ready() -> void:
	SignalBus.connect("put_stuff_in_inventory", _put_stuff_in_inventory)



func _put_stuff_in_inventory(stuffs: Array) -> void:
	var empty_slots := []
	for slot in things_slots:
		if slot.find_child("Marker").get_child_count() == 0:
			empty_slots.append(slot)
	
	if stuffs.size() > empty_slots.size():
		return
		
	for i in stuffs.size():
		var thing = stuffs[i].thing_to_instantiate.instantiate()
		thing.collision_layer = 5
		thing.collision_mask = 5
		empty_slots[i].find_child("Marker").add_child(thing)
	
	animation_player.play("Come_Over")



func _insert_thing_to_entity_root_from_inventory(slot_id : int) -> void:
	if things_slots.size() <= slot_id:
		return
	
	var marker : Control = things_slots[slot_id].find_child("Marker")
	
	if marker.get_child_count() == 0:
		return
	
	var thing = marker.get_child(0)
	thing.reparent(Global.main_game.entity_root)



func _on_bring_down_detec_mouse_entered() -> void:
	animation_player.play("Come_Over")



func _on_bring_down_detec_mouse_exited() -> void:
	if !Global.main_game.player_hand.picking_up:
		animation_player.play_backwards("Come_Over")
	else:
		await get_tree().create_timer(1).timeout
		animation_player.play_backwards("Come_Over")



func _on_slot_gui_input(event: InputEvent, slot_id: int) -> void:
	if event.is_action_pressed("Pick Up"):
		_insert_thing_to_entity_root_from_inventory(slot_id)
