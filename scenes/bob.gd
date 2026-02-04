extends Sprite2D

var react={"anvil":[3,"Splat,He certainly didnt see that one coming"],"tap dance shoes":[5,"danced his heart out!"],
"50 hours marathon":[2,"bob hates running"],"20 course meal with beverages":
	[0,"Whatt all in one bite?!,no one beats bob when it comes to a mukbang"],"watching paint dry":[0,"Bob grabbed a snack while watching the paint dry he can do this all day"]}
signal npc_react(r)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	emit_signal("npc_react",react) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
