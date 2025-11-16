extends CanvasLayer

@onready var boost_bar = $boost_bar

func set_boost_value(value):
	boost_bar.value = value
