extends Node2D
class_name ConfettiThrower

@onready var confetti: Array[CPUParticles2D] = [
	$CPUParticles2D,
	$CPUParticles2D2,
	$CPUParticles2D3,
	$CPUParticles2D4,
	$CPUParticles2D5
]

func trigger_confetti() -> void:
	for particle in confetti:
		particle.emitting = true
	
