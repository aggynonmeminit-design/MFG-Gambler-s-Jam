extends Control
class_name UI_handler

@export_category("Screen")
## Duration of the screen transition, in seconds
@export var transition_duration := 1.0
## Last screen visited.
@export var last_screen : String
## Current screen being displayed.
@export var current_screen : String
## First screen that will be loaded on _ready().
@export var init_screen := "title_screen"
## The ColorRect used as the transition object. Normally its a black rectangle that covers the full screen.
@export var transition_screen: ColorRect

#=========================================================================================================================================================#

func _ready() -> void:
	handle_transition(get_next_screen(init_screen))
	SignalBus.connect("screen_transition", change_screen)



## First value -> coming_from_screen: String, used to get the name of the screen you came from.
## Second value -> next_screen: String, used to get the name of the screen you are going to.
## To return to last screen, you need to set "next_screen" to "". If "coming_from_screen" is set to "", it won't change the last_screen's value
func change_screen(coming_from_screen : String, next_screen : String):
	current_screen = next_screen
	var screen := get_next_screen(next_screen)
	
	await handle_transition(screen)
	if coming_from_screen:
		last_screen = coming_from_screen



## Converts the string used to locate a screen (screen_name) in it's node form (Screen). Used for transition between them.
## If next_screen == "", it will try to return to the last screen visited.
func get_next_screen(next_screen : String) -> Screen:
	for screen in get_parent().get_children():
		if screen is Screen and (last_screen.to_lower() if !next_screen else next_screen.to_lower()) == screen.screen_name.to_lower():
			return screen
	
	push_error("Error: next_screen_not_found, value -> " + next_screen)
	return null



## Executes the transition from one screen to another, requires a Screen node.
func handle_transition(screen: Screen):
	transition_screen.modulate = Color.TRANSPARENT
	transition_screen.show()
	
	var tween := get_tree().create_tween().set_trans(Tween.TRANS_SINE)
	
	tween.tween_property(transition_screen, "modulate", Color.BLACK, transition_duration)
	await tween.finished
	
	hide_screens()
	
	if screen:
		screen.show()
	else:
		push_error("Screen not found! Showing no screen Shikanokonoko koshi tantan instead.")
	
	SignalBus.emit_signal("middle_of_screen_transition")
	
	tween = get_tree().create_tween().set_trans(Tween.TRANS_SINE)
	
	tween.tween_property(transition_screen, "modulate", Color.TRANSPARENT, transition_duration)
	await tween.finished
	
	transition_screen.hide()



func hide_screens():
	for screen in get_parent().get_children():
		if screen is Screen:
			screen.hide()
