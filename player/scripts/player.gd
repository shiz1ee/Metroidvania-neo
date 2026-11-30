class_name Player extends CharacterBody2D


#region /// State machine variables
var states : Array[ PlayerState ]
var current_state : PlayerState:
	get : return states.front()
var previous_state : PlayerState:
	get : return states[ 1 ]
#endregion

#region /// standard variables
var direction : Vector2 = Vector2.ZERO
var gravity : float = 9.8
#endregion

func _ready() -> void:
	initialize_states()
	pass

func _process( _delta: float) -> void:
	change_state( current_state.process( _delta) )
	pass



func _physics_process( _delta: float) -> void:
	pass

func initialize_states() -> void:
	states = []
	for mlem in $States.get_children():
		if mlem is PlayerState:
			states.append( mlem )
			mlem.player = self
	
	if states.size() == 0:
		return
	
	for state in states:
		state.init()
	
	change_state( current_state )
	current_state.enter()


func change_state( new_state : PlayerState ) -> void:
	if new_state == null:
		return
	elif new_state == current_state:
		return
	
	if current_state:
		current_state.exit()
	
	states.push_front( new_state )
	current_state.enter()
	
	states.resize( 3 )
	pass
