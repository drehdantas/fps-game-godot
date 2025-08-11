extends Control

onready var health_label = $HealthLabel
onready var ammo_label = $AmmoLabel

func update_health(cur_hp, max_hp):
	health_label.text = "Health: %d/%d" % [cur_hp, max_hp]

func update_ammo(ammo):
	ammo_label.text = "Ammo: %d" % ammo
