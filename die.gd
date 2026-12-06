extends Button

var value: int = 6:
	set(new):
		self.text = str(new)
		value = new
