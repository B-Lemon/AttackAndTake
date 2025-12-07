extends Node
class_name NetworkHandler

# Default IP and Port
const DEF_PORT : int = 6767

# UI Nodes
@onready var startUI: CenterContainer = $StartScreen
@onready var gameUI: Control = $InGameUI


var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()

func _ready() -> void:
	startUI.serverStarted.connect(makeServer)

func makeServer( name: String, url: String):
	peer.create_server(DEF_PORT)
	multiplayer.multiplayer_peer = peer
