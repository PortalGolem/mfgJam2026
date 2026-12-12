extends Node2D

@export var centerOffsetRatio = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var defaultHeight:float = get_bounding_box(self).size.y
	var targetScale := get_viewport().get_visible_rect().size.y/defaultHeight
	scale = Vector2.ONE * (targetScale)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




# this code was shamelessly stolen from reddit user u/ju_again
# thank you for your service!

func get_bounding_box(root: Node2D) -> Rect2:
	var rect := Rect2();
	var children := root.get_children();
	while children:
		var child = children.pop_back();
		children.append_array(child.get_children());
			
		if child.has_method('get_rect') and child.has_method('to_global'):
			var child_rect := child.get_rect() as Rect2;
			child_rect.position = child.to_global(child_rect.position);
			rect = rect.merge(child_rect);
			
	return rect;
