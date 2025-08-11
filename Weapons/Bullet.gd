extends KinematicBody

export var speed : float = 30.0
export var damage : int = 1

onready var bulletImpactScene = load("res://Weapons/FX/BulletImpact.tscn")
onready var bulletHoleScene = load("res://Weapons/FX/BulletHole.tscn")

# called every frame
func _physics_process(delta):
	var motion = global_transform.basis.z * speed * delta
	var collision = move_and_collide(motion)
	
	if collision:
		handle_collision(collision)

func handle_collision(collision):
	var body = collision.collider
	
	if body.has_method("take_damage"):
		body.take_damage(damage)
	else:
		# create an impact effect
		var impact = bulletImpactScene.instance()
		get_parent().add_child(impact)
		impact.global_transform.origin = collision.position

		# create a bullet hole decal
		var hole = bulletHoleScene.instance()
		get_parent().add_child(hole)
		hole.global_transform.origin = collision.position
		hole.look_at(collision.position + collision.normal, Vector3.UP)

	destroy()

# destroys the bullet
func destroy ():
	queue_free()
	pass
