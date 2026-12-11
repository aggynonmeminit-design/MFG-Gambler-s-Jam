extends Node

func _restart_tween(_tween : Tween) -> Tween:
	if _tween and _tween.is_valid():
		_tween.kill() # drop old anim so tweens dont fight
	_tween = create_tween()
	return _tween
