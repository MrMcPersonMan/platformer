extends Node
class_name HealthManager
@export var collisionShape:Area2D
var health := 0:
	set(value):
		health = value
		if health <= 0:
			health = 0
			die.emit()
		if health > maxHealth:
			health = maxHealth
var maxHealth := 0
var bossArea := false
@export var respawnPoint:Vector2 = Vector2.ZERO

signal die
signal damager
signal respawn

func _ready() -> void:
	collisionShape.area_entered.connect(collision)

func collision(area:Area2D):
	if area is Hazard:
		hazardRespawn(area)
	if area is Respawn:
		touchedCheckpoint(area)
	if area is Damager:
		healthDamage(area)

func hazardRespawn(_hazard:Hazard):
	respawn.emit(respawnPoint)
	

func healthDamage(hazard:Damager):
	var damage:int = hazard.getDamage()
	health -= damage
	damager.emit()
	
func touchedCheckpoint(checkpoint:Respawn):
	respawnPoint = checkpoint.getRespawnLocation()

func updateCheckpoint(pos:Vector2):
	respawnPoint = pos
