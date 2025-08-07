@tool
class_name LS2MapConfigGenerator
extends Node

@export var map_name: String = "gm_drystate2"
@export var weaponsc: Array[int] = [15, 45, 45, 10, 45]
@export var zone_radius = 36000
@export var playerspawns: PackedVector3Array:
	set(value):
		playerspawns = value
		var playerspawns_size_new: int = playerspawns.size()
		if playerspawns_size != playerspawns.size():
			playerspawns_size = playerspawns.size()
			setup_markers("Playerspawns", playerspawns)
@export var initialspawns: PackedVector3Array:
	set(value):
		initialspawns = value
		var initialspawns_size_new: int = initialspawns.size()
		if initialspawns_size != initialspawns.size():
			initialspawns_size = initialspawns.size()
			setup_markers("Initialspawns", initialspawns)
@export var vehiclepositions: PackedVector3Array:
	set(value):
		vehiclepositions = value
		var vehiclepositions_size_new: int = vehiclepositions.size()
		if vehiclepositions_size != vehiclepositions_size_new:
			vehiclepositions_size = vehiclepositions_size_new
			setup_markers("Vehiclepositions", vehiclepositions)
@export var flyingvehiclespawns: PackedVector3Array:
	set(value):
		flyingvehiclespawns = value
		var flyingvehiclespawns_size_new: int = flyingvehiclespawns.size()
		if flyingvehiclespawns_size != flyingvehiclespawns_size_new:
			flyingvehiclespawns_size = flyingvehiclespawns_size_new
			setup_markers("FlyingVehiclespawns", flyingvehiclespawns)
@export var nukepositions: PackedVector3Array:
	set(value):
		nukepositions = value
		var nukepositions_size_new: int = nukepositions.size()
		if nukepositions_size != nukepositions_size_new:
			nukepositions_size = nukepositions_size_new
			setup_markers("Nukepositions", nukepositions)
@export var supplydrops: PackedVector3Array:
	set(value):
		supplydrops = value
		var supplydrops_size_new: int = supplydrops.size()
		if supplydrops_size != supplydrops_size_new:
			supplydrops_size = supplydrops_size_new
			setup_markers("Supplydrops", supplydrops)
@export var endpositions: PackedVector3Array:
	set(value):
		endpositions = value
		var endpositions_size_new: int = endpositions.size()
		if endpositions_size != endpositions_size_new:
			endpositions_size = endpositions_size_new
			setup_markers("Endpositions", endpositions)
@export var weaponspawns: PackedVector3Array:
	set(value):
		weaponspawns = value
		var weaponspawns_size_new: int = weaponspawns.size()
		if weaponspawns_size != weaponspawns_size_new:
			weaponspawns_size = weaponspawns_size_new
			setup_markers("Weaponspawns", weaponspawns)
@export var attachzspawns: PackedVector3Array:
	set(value):
		attachzspawns = value
		var attachzspawns_size_new: int = attachzspawns.size()
		if attachzspawns_size != attachzspawns_size_new:
			attachzspawns_size = attachzspawns_size_new
			setup_markers("Attachzspawns", attachzspawns)

var playerspawns_size: int = 0
var initialspawns_size: int = 0
var vehiclepositions_size: int = 0
var flyingvehiclespawns_size: int = 0
var nukepositions_size: int = 0
var supplydrops_size: int = 0
var endpositions_size: int = 0
var weaponspawns_size: int = 0
var attachzspawns_size: int = 0


func _enter_tree() -> void:
	var child_count: int = get_child_count()
	if child_count == 0:
		create_category("Playerspawns")
		create_category("Initialspawns")
		create_category("Vehiclepositions")
		create_category("FlyingVehiclespawns")
		create_category("Nukepositions")
		create_category("Supplydrops")
		create_category("Endpositions")
		create_category("Weaponspawns")
		create_category("Attachzspawns")


func create_category(category_name: String) -> void:
	var node_3d = Node3D.new()
	node_3d.name = category_name
	add_child(node_3d)
	node_3d.owner = self.get_parent()


func create_marker(parent_node: Node3D, number: int, pos: Vector3) -> void:
	var marker_3d = LS2Marker3D.new()
	marker_3d.name = "LS2Marker3D"
	marker_3d.position = pos
	marker_3d.marker_number = number
	parent_node.add_child(marker_3d, true)
	marker_3d.owner = self.get_parent()


func setup_markers(category_name: String, packed_vector3_array: PackedVector3Array) -> void:
	var category: Node3D = get_node_or_null(category_name)
	if category:
		for child in category.get_children():
			category.remove_child(child)
			child.queue_free()

		if not packed_vector3_array.is_empty():
			var number: int = 0
			for pos in packed_vector3_array:
				create_marker(category, number, pos)
				number += 1
