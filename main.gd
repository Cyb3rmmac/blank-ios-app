extends Control
## Test pattern: a border on the very edge of the window and the sizes the phone reports.

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	get_tree().root.size_changed.connect(queue_redraw)


func _process(_delta: float) -> void:
	if Engine.get_process_frames() % 60 == 0:
		queue_redraw()
		print("PATTERN window %s screen %s safe %s" % [DisplayServer.window_get_size(), DisplayServer.screen_get_size(), DisplayServer.get_display_safe_area()])


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.1, 0.3, 0.6))
	draw_rect(Rect2(Vector2.ZERO, size).grow(-6.0), Color(1.0, 0.8, 0.0), false, 12.0)
	var k: Vector2 = size / Vector2(DisplayServer.window_get_size())
	var sa: Rect2 = Rect2(DisplayServer.get_display_safe_area())
	draw_rect(Rect2(sa.position * k, sa.size * k), Color.WHITE, false, 4.0)
	draw_string(ThemeDB.fallback_font, size * 0.5 - Vector2(300, 0), "window %s  safe %s" % [DisplayServer.window_get_size(), sa], HORIZONTAL_ALIGNMENT_LEFT, -1, 28)
