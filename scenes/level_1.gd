extends Node2D


@onready var stars = [
	$Stars/star1,
	$Stars/star2,
	$Stars/star3,
	$Stars/star4,
	$Stars/star5
]
var cli_r
var cli_file
var cli_info
var actions
@onready var feed= $file_design/feedback
@onready var feedr=$file_design/feedback_t
@onready var star_filled = preload("res://sprites/star.png")
@onready var star_empty = preload("res://sprites/empty_star.png")
@onready var client=$cli/client
@onready var btn1=$Control/VBoxContainer/Button1
@onready var btn2=$Control/VBoxContainer/Button2
@onready var btn3=$Control/VBoxContainer/Button3
@onready var btn4=$Control/VBoxContainer/Button4
@onready var hide=$next_client
@onready var sprite=$cli/client/Sprite2D

signal increase_index
func _on_client_cli_file(r: Variant) -> void:
	cli_info=r[0]
	cli_r=r[1]
	actions=r[2]

	

func display_stars(star_count):
	for i in range(5):
		if i < star_count:
			stars[i].texture = star_filled
		else:
			stars[i].texture = star_empty
			
func reset_stars(star_count):
	for i in range(5):
		stars[i].texture = star_empty




func set_file_info(info):
	$file_design/info.text=info["info"]
	$file_design/client_name.text=info["client_name"]
	$file_design/Preferences.text=info["Preferences"]
	$file_design/feedback.text=""
	$file_design/feedback.text=""

func set_btn_info(intel):
	btn1.text=actions[0]
	btn2.text=actions[1]
	btn3.text=actions[2]
	btn4.text=actions[3]

func set_result(text):
	
	var stars=cli_r[text][0]
	if stars>2:
		sprite.texture=load("res://sprites/"+cli_info["client_name"]+".png")
	display_stars(stars)
	var feedback=cli_r[text][1]
	feed.text=feedback
	feedr.text="FEEDBACK"
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_file_info(cli_info)
	set_btn_info(actions)
	hide.visible=false

	
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


	 # Replace with function body.

func _on_button_pressed() -> void:#button1
	var button_text=$Control/VBoxContainer/Button1.text
	set_result(button_text)
	hide.visible=true

	
func _on_button_2_pressed() -> void:#button2
	var button_text=$Control/VBoxContainer/Button2.text
	set_result(button_text)
	hide.visible=true
	
func _on_submit_pressed() -> void:#button3
	var button_text=$Control/VBoxContainer/Button3.text
	set_result(button_text)
	hide.visible=true # Replace with function body.

func _on_button_4_pressed() -> void:
	var button_text=$Control/VBoxContainer/Button4.text
	set_result(button_text)
	hide.visible=true



	
	


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn") # Replace with function body.


func _on_next_client_pressed() -> void:
	emit_signal("increase_index")
	set_file_info(cli_info)
	set_btn_info(actions)
	hide.visible=false
	reset_stars(5)
	
	
