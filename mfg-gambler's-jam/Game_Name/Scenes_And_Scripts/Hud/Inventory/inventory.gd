extends Control

#go to stuff box -> select bullshit -> confirm go backing -> go back -> inventory comes down -> stuff is in inventory -> drag stuff into level 



@export var thing_slots_node   : HBoxContainer
@export var animation_player   : AnimationPlayer 

var inventory                  : Dictionary[String, Thing] = {}
var things_slots               : Array                     = thing_slots_node.get_children()

func _ready() -> void:
	SignalBus.connect("put_stuff_in_inventory", _put_stuff_in_inventory)

func _put_stuff_in_inventory(stuffs: Array) -> void:
	if stuffs.size() > 5 - inventory.size():
		return
	else:
		for stuff in stuffs:
			inventory.get_or_add(stuff.Name, stuff)
		_put_inventory_stuff_in_slots()


func _put_inventory_stuff_in_slots() -> void:
	for thing in inventory:
		pass
		var slot = things_slots.get(inventory.keys().find(thing))
		slot.add_child(inventory.get(thing))
