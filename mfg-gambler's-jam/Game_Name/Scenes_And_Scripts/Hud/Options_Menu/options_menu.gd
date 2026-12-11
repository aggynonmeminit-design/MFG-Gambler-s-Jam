extends Screen

@onready var tab_bar: TabBar = %TabBar
@export var main_container: VBoxContainer
@export var screen_name_label: Label

var config := ConfigFile.new()

#==================================================================================================================#

func _ready() -> void:
	_on_tab_changed(tab_bar.current_tab)
	SignalBus.connect("save_input_actions", save_user_config_file)



func _on_tab_changed(tab_idx: int) -> void:
	next_screen = tab_bar.get_tab_title(tab_idx)
	var next_screen_node : Screen
	
	for screen in main_container.get_children():
		if screen is Screen and screen.screen_name.to_lower() == next_screen.to_lower():
			next_screen_node = screen
	
	screen_name_label.text = next_screen
	hide_sub_screens_and_show_selected_one(next_screen_node)
	SignalBus.emit_signal("player_hand_click_off")



func hide_sub_screens_and_show_selected_one(screen_node : Screen) -> void:
	for screen in main_container.get_children():
		if screen is Screen:
			screen.hide()
	
	if !screen_node:
		push_error("Sub_screen not found...")
		return
	
	screen_node.show()



func _on_tab_bar_mouse_entered() -> void:
	SignalBus.emit_signal("player_hand_hover_on")


func _on_tab_bar_mouse_exited() -> void:
	SignalBus.emit_signal("player_hand_hover_off")


func _on_tab_bar_clicked(tab: int) -> void:
	SignalBus.emit_signal("player_hand_click")



func _exit_screen() -> void:
	save_user_config_file()
	SignalBus.emit_signal("screen_transition", screen_name, "title_screen")







## essa função tem um problema -> não salva caso tenha 2 keybinds
func save_user_config_file():
	for action in InputMap.get_actions():
		if not str(action).begins_with("ui_"):
			config.set_value("Keybinds", action, InputMap.action_get_events(action)) #substituir keybinds pelo id do player? sla, se não todos os players ficam com os mesmos controles
	
	config.save("user://keybinds.cfg")
