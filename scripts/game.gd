extends Node

signal gain_changed(new_gain)
signal tier_changed(new_teir)

enum Tier {First, Second, Third, Fourth}
const Tier_Names:= ["First", "Second", "Third", "Fourth"]
const Min_gains:= 1
const Max_gains:=11



var gain: int=Min_gains:
	set(value):
		var next_Gain := clampi(value, Min_gains, Max_gains)
		if next_Gain == gain:
			return
		var prev_gain:= gain
		gain = next_Gain
		gain_changed.emit(gain,prev_gain)
		_refresh_tier()
		
var tier: Tier = Tier.First

func _refresh_tier() -> void:
	var next_tier := tier_for(gain)
	if next_tier == tier:
		return

	var prev_tier := tier
	tier = next_tier
	tier_changed.emit(tier, prev_tier)
func tier_for(g: int) -> Tier:
	if g <= 3:
		return Tier.First
	if g <= 6:
		print("tier changed to second")
		return Tier.Second
	if g <= 9:
		return Tier.Third
	return Tier.Fourth
func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and not event.echo):
		return

	if event.keycode == KEY_E:
		print("tier up")
		gain = gain+1
	elif event.keycode == KEY_Q:
		print("tier down")
		gain = gain -1
