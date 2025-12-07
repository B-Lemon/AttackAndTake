extends Control
class_name UserInterface

var player_name: String
var address: String

const DEF_PORT: int = 6767
const DEF_ADDRESS: String = "ws://localhost"

@onready var menu: CenterContainer = $Menu
@onready var player_list: ItemList = $PlayerList

var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()

func _ready() -> void:
	menu.join.button_up.connect(connect_to_host)
	menu.host.button_up.connect(make_host)
	multiplayer.connected_to_server.connect(connected)
	multiplayer.server_disconnected.connect(close_network)
	multiplayer.peer_connected.connect(peer_connected)


@rpc
func add_player(p_name) -> void:
	player_list.add_item(p_name)

func add_server(s_name : String) -> void:
	player_list.add_item(s_name + " (host)")

#region Network

func make_host():
	multiplayer.multiplayer_peer = null
	peer.create_server(DEF_PORT)
	multiplayer.multiplayer_peer = peer
	player_name = menu.get_entered_name()
	add_server(player_name)

func connect_to_host():
	multiplayer.multiplayer_peer = null
	address = menu.get_entered_address()
	peer.create_client("ws://localhost:6767")
	multiplayer.multiplayer_peer = peer

func connected():
	player_name = menu.get_entered_name()
	add_player.rpc(player_name)

func peer_connected(id: int):
	print("Peer conncted : ", id)

func close_network() -> void:
	multiplayer.multiplayer_peer = null
	peer.close()
#endregion
