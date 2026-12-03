class_name food_characteristics
extends Resource

@export var item_name: String = ""

@export_enum("SALTY", "SWEET", "BLAND") 
var taste: Array[String] = []
@export_enum("DRY", "WET", "DRY/WET") 
var dry_wet: String = "DRY"
@export_enum("CAN", "BOX", "PACK") 
var packaging: String = "PACK"
@export_enum("MEAT", "BEEF", "VEGAN", "CARB", "SOUP", "CORN", "SUGAR", "FRUIT") 
var types: Array[String] = []

@export var absolute_descriptor: Array[String] = []
