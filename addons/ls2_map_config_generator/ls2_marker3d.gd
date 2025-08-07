@tool
class_name LS2Marker3D
extends Marker3D

@export var array_name: String
@export var marker_number: int

var marker_position: Vector3


func _ready() -> void:
	array_name = get_parent().name.to_lower()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if get_node("../../").get(array_name)[marker_number] != position:
		var packed_vector3_array: PackedVector3Array = get_node("../../").get(array_name)
		packed_vector3_array[marker_number] = position
		get_node("../../").set(array_name, packed_vector3_array)
