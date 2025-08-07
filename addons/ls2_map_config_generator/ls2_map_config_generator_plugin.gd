@tool
extends EditorPlugin

var placeholder: String = \
'rp_deadcity = {
	weaponsc = {15,45,45,10,45}, -- 160 spawns total
	zone_radius = 30000,
	playerspawns = {
		Vector(59.576290130615, 4432.5415039063, 22.04460144043),
		Vector(4457.6396484375, 5632.7553710938, 26.04335975647),
		Vector(7433.8095703125, 5222.4052734375, 49.643802642822),
		Vector(4548.9677734375, -1821.3543701172, 26.041233062744),
		Vector(3748.1799316406, 2148.0070800781, 26.037790298462),
		Vector(83.626655578613, -2399.7448730469, 360)
	},
	initialspawns = {
		Vector(-160.80392456055, -383.12686157227, 60),
		Vector(-63.686141967773, -382.63711547852, 60),
		Vector(256.11196899414, -798.73388671875, 60),
		Vector(355.90145874023, -800.86303710938, 60),
		Vector(256.4765625, -894.99359130859, 60)
	},
	vehiclepositions = {
		Vector(-440, 2800, 60),
		Vector(100, 3195, 60),
		Vector(-5060, -520, 60),
		Vector(-1100, 4500, 60),
		Vector(-3175, 1640, 60)
	},
	flying_vehiclespawns = {
		Vector(50000, 50000, -50000)
	},
	events = {
		nukepositions = {
			Vector(10704.918945, 491.011749, 3500),
			Vector(1418.863647, -9588.718750, 3500),
			Vector(-9410.449219, -1287.272217, 3500),
			Vector(-1031.014526, 7943.397461, 3500)
		},
		supplydrops = {
			Vector(5370, -2590, 3500),
			Vector(100, -2390.765625, 3500),
			Vector(1400, -5680, 3500),
			Vector(3450, 3900, 3500)
		}
	},
	endpositions = {
		Vector(96.48802947998, -4095.6184082031, 170.27978515625),
		Vector(90.207107543945, -637.2978515625, 26.153388977051),
		Vector(45.288589477539, 1378.3780517578, 234.04780578613),
		Vector(2497.091796875, -3398.4260253906, 25.999357223511),
		Vector(-5560, 325, 112.5)
	},
	playermodels = {
		"models/player/group03/female_01.mdl",
		"models/player/group03/female_02.mdl",
		"models/player/group03/female_03.mdl",
		"models/player/group03/female_04.mdl",
		"models/player/group03/female_05.mdl",
		"models/player/group03/female_06.mdl",
		"models/player/group03/male_01.mdl",
		"models/player/group03/male_02.mdl",
		"models/player/group03/male_03.mdl",
		"models/player/group03/male_04.mdl",
		"models/player/group03/male_05.mdl",
		"models/player/group03/male_06.mdl",
		"models/player/group03/male_07.mdl",
		"models/player/group03/male_08.mdl",
		"models/player/group03/male_09.mdl"
	},
	weaponspawns = {
		Vector(2971.5895996094, 4956.4467773438, 92.03604888916),
		Vector(3301.0012207031, 4956.8095703125, 92.055519104004),
		Vector(3297.833984375, 4648.3295898438, 92.042938232422),
		Vector(3298.8784179688, 4963.9350585938, 604.01055908203),
		Vector(-306.85122680664, -2615.8286132813, 212.03425598145)
	},
	attachzspawns = {
		Vector(2971.5895996094, 4956.4467773438, 92.03604888916),
		Vector(3301.0012207031, 4956.8095703125, 92.055519104004),
		Vector(3297.833984375, 4648.3295898438, 92.042938232422),
		Vector(-29.845588684082, -2543.4990234375, 84.058418273926),
		Vector(489.01910400391, -2232.4096679688, 60.008403778076),
		Vector(181.84916687012, -2456.6625976563, 212.01892089844),
		Vector(-24.555479049683, -2185.162109375, 212.03604125977),
		Vector(-306.85122680664, -2615.8286132813, 212.03425598145)
	}
},'
var node_to_edit: Node
var generator_button: Button
var config_window: AcceptDialog
var text_edit: TextEdit


func _enable_plugin() -> void:
	# Add autoloads here.
	pass


func _disable_plugin() -> void:
	# Remove autoloads here.
	pass


func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	add_custom_type("LS2MapConfigGenerator", "Node", preload("ls2_map_config_generator_node.gd"), \
	preload("electricity-svgrepo-com.svg"))
	add_custom_type("LS2Marker3D", "Marker3D", preload("ls2_marker3d.gd"), \
	preload("aim-target-svgrepo-com.svg"))


func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	remove_custom_type("LS2MapConfigGenerator")
	remove_custom_type("LS2Marker3D")


func _handles(object) -> bool:
	return object is LS2MapConfigGenerator


func _edit(object: Object) -> void:
	if !object:
		return

	node_to_edit = object


func _make_visible(visible: bool) -> void:
	if visible:
		_add_button()
	else:
		_remove_button()


func _add_button() -> void:
	if generator_button:
		return
	
	generator_button = Button.new()
	generator_button.text = "Generate config"
	generator_button.focus_mode = Control.FOCUS_NONE
	generator_button.flat = true
	generator_button.pressed.connect(_on_generator_button_pressed)
	add_control_to_container(EditorPlugin.CONTAINER_SPATIAL_EDITOR_MENU, generator_button)


func _remove_button() -> void:
	if generator_button:
		remove_control_from_container(EditorPlugin.CONTAINER_SPATIAL_EDITOR_MENU, generator_button)
		generator_button.queue_free()
		generator_button = null


func trim_string(str: String) -> String:
	return str.substr(1, str.length() - 2)


func multiply_vector3(vector: Vector3) -> Vector3:
	var inverted_vector: Vector3 = Vector3(vector.x, -vector.z, vector.y)
	return inverted_vector * Vector3(50, 50, 50)


func vectors_string(tabs: int, packed_vector3_array: PackedVector3Array) -> String:
	var tabs_str: String = "\t".repeat(tabs)
	var vectors_string: String
	var number: int = 0
	for s in packed_vector3_array:
		if number == packed_vector3_array.size() - 1:
			vectors_string += tabs_str + "Vector(" + trim_string(str(multiply_vector3(s))) + ")\n"
		else:
			vectors_string += tabs_str + "Vector(" + trim_string(str(multiply_vector3(s))) + "),\n"
		number += 1
	return vectors_string


func _on_generator_button_pressed() -> void:
	if config_window:
		return

	config_window = AcceptDialog.new()
	config_window.ok_button_text = "Copy to clipboard"
	config_window.title = "Generated config"
	config_window.initial_position = Window.WINDOW_INITIAL_POSITION_CENTER_MAIN_WINDOW_SCREEN
	config_window.size = Vector2i(563, 400)
	config_window.show()
	config_window.canceled.connect(_on_config_window_canceled)
	config_window.confirmed.connect(_on_config_window_confirmed)

	text_edit = TextEdit.new()
	text_edit.placeholder_text = placeholder

	var ls2_map_config_generator: LS2MapConfigGenerator = \
	EditorInterface.get_edited_scene_root().get_node("LS2MapConfigGenerator")
	var weaponsc: Array[int] = ls2_map_config_generator.weaponsc
	var weaponsc_str: String = trim_string(str(weaponsc))
	var sum: int = 0
	for w in weaponsc:
		sum += w
	var playerspawns_str: String = vectors_string(3, ls2_map_config_generator.playerspawns)
	var initialspawns_str: String = vectors_string(3, ls2_map_config_generator.initialspawns)
	var vehiclepositions_str: String = vectors_string(3, ls2_map_config_generator.vehiclepositions)
	var flyingvehiclespawns_str: String = vectors_string(3, ls2_map_config_generator.flyingvehiclespawns)
	var nukepositions_str: String = vectors_string(4, ls2_map_config_generator.nukepositions)
	var supplydrops_str: String = vectors_string(4, ls2_map_config_generator.supplydrops)
	var endpositions_str: String = vectors_string(3, ls2_map_config_generator.endpositions)
	var weaponspawns_str: String = vectors_string(3, ls2_map_config_generator.weaponspawns)
	var attachzspawns_str: String = vectors_string(3, ls2_map_config_generator.attachzspawns)

	var generated_text: String = "\t" + ls2_map_config_generator.map_name + " = {\n" + \
	"\t\tweaponsc = {" +  weaponsc_str + "}, -- " + str(sum) + " spawns total\n" + \
	"\t\tzone_radius = " + str(ls2_map_config_generator.zone_radius) + ",\n" + \
	"\t\tplayerspawns = {\n" + \
	playerspawns_str + \
	"\t\t},\n" + \
	"\t\tinitialspawns = {\n" + \
	initialspawns_str + \
	"\t\t},\n" + \
	"\t\tvehiclepositions = {\n" + \
	vehiclepositions_str + \
	"\t\t},\n" + \
	"\t\tflying_vehiclespawns = {\n" + \
	flyingvehiclespawns_str + \
	"\t\t},\n" + \
	"\t\tevents = {\n" + \
	"\t\t\tnukepositions = {\n" + \
	nukepositions_str + \
	"\t\t\t},\n" + \
	"\t\t\tsupplydrops = {\n" + \
	supplydrops_str + \
	"\t\t\t},\n" + \
	"\t\t},\n" + \
	"\t\tendpositions = {\n" + \
	endpositions_str + \
	"\t\t},\n" + \
	'\t\tplayermodels = {
			"models/player/group03/female_01.mdl",
			"models/player/group03/female_02.mdl",
			"models/player/group03/female_03.mdl",
			"models/player/group03/female_04.mdl",
			"models/player/group03/female_05.mdl",
			"models/player/group03/female_06.mdl",
			"models/player/group03/male_01.mdl",
			"models/player/group03/male_02.mdl",
			"models/player/group03/male_03.mdl",
			"models/player/group03/male_04.mdl",
			"models/player/group03/male_05.mdl",
			"models/player/group03/male_06.mdl",
			"models/player/group03/male_07.mdl",
			"models/player/group03/male_08.mdl",
			"models/player/group03/male_09.mdl"
		},\n' + \
	"\t\tweaponspawns = {\n" + \
	weaponspawns_str + \
	"\t\t},\n" + \
	"\t\tattachzspawns = {\n" + \
	attachzspawns_str + \
	"\t\t},\n" + \
	"\t},"

	text_edit.text = generated_text
	add_child(config_window)
	config_window.add_child(text_edit)


func _on_config_window_canceled() -> void:
	config_window.queue_free()
	config_window = null


func _on_config_window_confirmed() -> void:
	text_edit.select_all()
	text_edit.copy()
	config_window.queue_free()
	config_window = null
