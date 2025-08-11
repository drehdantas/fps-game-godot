extends MeshInstance

var ammo = 15
onready var bulletScene = load("res://Weapons/BulletPistol.tscn")
onready var muzzleFlashScene = load("res://Weapons/FX/MuzzleFlash.tscn")
onready var muzzle : Spatial = get_node("../Muzzle")
onready var anim_player = get_parent().get_parent().get_node("AnimationPlayer")
#onready var shoot_sound = load("res://Weapons/FX/pistol_shot.wav")
#onready var audio_player = AudioStreamPlayer3D.new()

onready var ui = get_node("/root/L_Main/CanvasLayer/GameUI")

func _ready():
	#add_child(audio_player)
	#audio_player.stream = shoot_sound
	ui.update_ammo(ammo)
	pass

func _process(delta):
	shoot()

func shoot():
	if Input.is_action_just_pressed("shoot") and ammo > 0:
		fire()
	pass

func fire ():
	#audio_player.play()
	anim_player.play("AssaultFire")

	var flash = muzzleFlashScene.instance()
	muzzle.add_child(flash)

	var bullet = bulletScene.instance()
	get_tree().get_root().get_node("L_Main").add_child(bullet)
	bullet.global_transform = muzzle.global_transform
	ammo -= 1
	ui.update_ammo(ammo)
	pass

func add_ammo (amount):
	ammo += amount

#	ui.update_ammo_text(ammo)
	pass
pass
