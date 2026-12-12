extends BaseModule
class_name ButtonInteractableModule ## For using this module you just make it child of anything you want to make interactable with a button, then you link the signals to any other script

signal pressing(delta: float)
signal unpressing(delta: float)

## This equivalent to execute _physics_process(delta). This also only executes when the pressed variable of a button is true
func process_press(delta: float):
	pressing.emit(delta)
	
## This equivalent to execute _physics_process(delta). This also only executes when the pressed variable of a button is false
func process_unpress(delta: float):
	unpressing.emit(delta)
