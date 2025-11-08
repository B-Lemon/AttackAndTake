extends Node3D

const defaultNames : Array[String] = [
	"Pomni",
	"Jax",
	"Ragatha",
	"Zooble",
	"Gangle",
	"Kinger",
	"Caine",
	"Bubble"
]

# Player Turn System
var numberOfPlayers : int = 0
var Players : Array[Player] = []
var turnNumber : int = 0
var setUpPhase : bool = true
var currentPlayerTurn : int = 0
@onready var playersNode = %Players

# Preload scenes
var PlayerScene : PackedScene = preload("res://scenes/player.tscn")

func _ready() -> void:
	add_player()
	add_player()
	Players[0].isTurn = true


func progressTurn():
	turnNumber += 1
	currentPlayerTurn += 1
	currentPlayerTurn %= numberOfPlayers
	print(Players[currentPlayerTurn].PlayerName)
	for p in Players:
		p.isTurn = p.index == currentPlayerTurn


func add_player(newName : String = defaultNames[numberOfPlayers]):
	var newPlayer : Player = PlayerScene.instantiate()
	newPlayer.name = newName
	newPlayer.PlayerName = newName
	newPlayer.index = numberOfPlayers
	numberOfPlayers += 1
	newPlayer.turnEnd.connect(progressTurn)
	playersNode.add_child(newPlayer)
	newPlayer.owner = playersNode
	Players.append(newPlayer)
