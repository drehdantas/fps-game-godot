extends KinematicBody

enum State {
	IDLE,
	CHASE,
	ATTACK
}

var state = State.IDLE

# stats
var health : int = 30
var moveSpeed : float = 2.0

# attacking
var damage : int = 5
var attackRate : float = 1.0
var attackDist : float = 2.0
var scoreToGive : int = 10

#physics
var vel : Vector3 = Vector3()
var gravity : float = 12.0

# components
onready var player : Node = get_node("/root/L_Main/Player")
onready var timer : Timer = get_node("Timer")
onready var raycast = get_node("RayCast")

func _ready():
	
	# setup the timer
	timer.set_wait_time(attackRate)
	timer.start()
	pass

func _physics_process(delta):

	# state machine
	match state:
		State.IDLE:
			# look for the player
			if can_see_player():
				state = State.CHASE
		State.CHASE:
			# move towards the player
			var dir = (player.translation - translation).normalized()
			dir.y = 0
			move_and_slide(dir * moveSpeed, Vector3.UP)

			# if we're close enough, attack
			if translation.distance_to(player.translation) < attackDist:
				state = State.ATTACK
		State.ATTACK:
			# if the player is too far away, chase them
			if translation.distance_to(player.translation) > attackDist:
				state = State.CHASE

	#apply gravity
	vel.y -= gravity * delta
	vel = move_and_slide(vel, Vector3.UP)
	pass

func can_see_player():
	raycast.cast_to = player.translation - translation
	raycast.force_raycast_update()
	if raycast.is_colliding():
		if raycast.get_collider() == player:
			return true
	return false

# called when we get damaged by the player
func take_damage (damage):
	
	health -= damage
	
	if health <= 0:
		die()
	pass

# called when our health reaches 0
func die ():
	
#	player.add_score(scoreToGive)
	queue_free()

# deals damage to the player
func attack ():
	
	player.take_damage(damage)
	pass
	
# called every 'attackRate' seconds
func _on_Timer_timeout():
	
	# if we're in the attack state, attack the player
	if state == State.ATTACK:
		attack()
	pass
pass
