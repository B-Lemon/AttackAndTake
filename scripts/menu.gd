extends CenterContainer

 # Start Buttons 
# @onready var SPbutton: Button = $PanelContainer/Margin/StartButtons/Singleplayer
@onready var MPbutton: Button = $PanelContainer/Margin/StartButtons/Multiplayer
@onready var exit: Button = $PanelContainer/Margin/StartButtons/Exit

# Network Buttons
@onready var name_edit: LineEdit = $PanelContainer/Margin/NetworkButtons/NameContainer/NameEdit
@onready var server_edit: LineEdit = $PanelContainer/Margin/NetworkButtons/ServerContainer/ServerEdit
@onready var join: Button = $PanelContainer/Margin/NetworkButtons/Buttons/Join
@onready var host: Button = $PanelContainer/Margin/NetworkButtons/Buttons/Host

# Containers
@onready var network_buttons: VBoxContainer = $PanelContainer/Margin/NetworkButtons
@onready var start_buttons: VBoxContainer = $PanelContainer/Margin/StartButtons

func _ready() -> void:
	MPbutton.button_up.connect(onMPclicked)

func get_entered_name() -> String:
	return name_edit.text

func get_entered_address() -> String:
	return server_edit.text

func onMPclicked():
	start_buttons.hide()
	network_buttons.show()
