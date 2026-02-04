extends Node2D
var index=0
@export var limit=2
@onready var sprite=$Sprite2D
var react_bob={"anvil":[3,"Splat,He certainly didnt see that one coming"],"tap dance shoes":[5,"danced his heart out!"],
"50 hour marathon":[2,"bob hates running"],"20 course meal with beverages":
	[0,"Whatt all in one bite?!,no one beats bob when it comes to a mukbang"],"watching paint dry":[0,"Bob grabbed a snack while watching the paint dry he can do this all day"]}
var info_bob={"info":"Age : 27| Occupation :mukbang enthusiast","client_name":"BOB FROM THE BAY","Preferences":"Wants to go out with a bang! , a last dance perhaps?"}
var action_bob=["anvil","tap dance shoes","50 hour marathon","20 course meal with beverages"]

var info_jessie={"info":"Age : 19| Occupation :Whats that?","client_name":"JESSIE JESTMAN","Preferences":"Thinks hes a funny guy, likes to cook,is unemployed lol"}
var action_jessie=["job application","cooking show","stand-up comedy","restaurant application"]
var react_jessie={"job application": [5, "Bro got disintegrated"],
	"cooking show": [3, "jessie tries cooking popcorn but gets popped by the corn"],
	"stand-up comedy": [2, "jessie kept laughing at his own jokes and ran out of breath"],
	"restaurant application": [0, "They hired him on the spot!,Mission failed!"]}

var client_list={"bob":[info_bob,react_bob,action_bob],"jessie":[info_jessie,react_jessie,action_jessie]}
var client_names=["bob","jessie"]
var client=client_names[index]
signal cli_file(r)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	emit_signal("cli_file",client_list[client])
	sprite.texture=load("res://sprites/"+client+"_new.png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_game_manager_increase_index() -> void:
	if index<limit:
		index+=1
		print(index)
		client=client_names[index]
		emit_signal("cli_file",client_list[client])
		sprite.texture=load("res://sprites/"+client+"_new.png")


		
