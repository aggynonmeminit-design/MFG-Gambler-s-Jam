extends Control

#go to stuff box -> select bullshit -> confirm go backing -> go back -> inventory comes down -> stuff is in inventory -> drag stuff into level 



@export var thing_slots_node    : HBoxContainer
@export var animation_player    : AnimationPlayer 
@export var bring_down_detector : Control

var inventory_keys              : Array
var inventory                   : Dictionary[String, Thing] = {}
@onready var things_slots       : Array = thing_slots_node.get_children()

#=======================================================================================#

func _ready() -> void:
	SignalBus.connect("put_stuff_in_inventory", _put_stuff_in_inventory)



func _put_stuff_in_inventory(stuffs: Array) -> void:
	if stuffs.size() > 5 - inventory.size():
		return
	else:
		for stuff in stuffs:
			var thing = stuff.thing_to_instantiate.instantiate()
			thing.collision_layer = 5
			thing.collision_mask = 5
			inventory.get_or_add(thing.name, thing)
		_put_inventory_stuff_in_slots()



func _put_inventory_stuff_in_slots() -> void:
	if inventory.is_empty():
		return
	for thing in inventory:
		pass
		var slot = things_slots.get(inventory.keys().find(thing))
		slot.find_child("Marker").add_child(inventory.get(thing))
	
	inventory_keys = inventory.keys()
	animation_player.play("Come_Over")



func _insert_thing_to_entity_root_from_inventory(slot_id : int) -> void:
	if things_slots.size() < slot_id:
		return
	
	if inventory.keys().size() < slot_id:
		return
	
	if inventory.get(inventory_keys.get(slot_id)) == null:
		return
	
	var thing = things_slots[slot_id].find_child("Marker").get_child(0)
	print(inventory)
	print(inventory.keys().get(slot_id))
	inventory.erase(inventory.keys().get(slot_id))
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
