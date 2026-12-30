class_name Menu
extends CanvasLayer

const TWITTER_LOGO: Texture2D = preload("res://assets/icons/x.svg")
const BSKY_LOGO: Texture2D = preload("res://assets/icons/bsky.svg")
const TWITCH_LOGO: Texture2D = preload("res://assets/icons/twitch.svg")
const DISCORD_LOGO: Texture2D = preload("res://assets/icons/discord.svg")

var bgm_entry: SliderEntry = preload("res://source/Menu/slider_entry.tscn").instantiate()
var sfx_entry: SliderEntry = preload("res://source/Menu/slider_entry.tscn").instantiate()
var twitter_button: SocialEntry = preload("res://source/Menu/SocialEntry.tscn").instantiate()
var bsky_button: SocialEntry = preload("res://source/Menu/SocialEntry.tscn").instantiate()
var twitch_button: SocialEntry = preload("res://source/Menu/SocialEntry.tscn").instantiate()
var discord_button: SocialEntry = preload("res://source/Menu/SocialEntry.tscn").instantiate()

@onready var menu_entries: VBoxContainer = %MenuEntries
@onready var social_entries: HBoxContainer = %SocialEntries


func _ready() -> void:
	visibility_changed.connect(on_visibility_changed)
	
	#region menu
	menu_entries.add_child(bgm_entry)
	bgm_entry.label.text = "BGM"
	bgm_entry.h_slider.value = Config.bgm_volume
	bgm_entry.value_changed.connect(func(x): Config.bgm_volume = x)
	
	menu_entries.add_child(sfx_entry)
	sfx_entry.label.text = "SFX"
	sfx_entry.h_slider.value = Config.sfx_volume
	sfx_entry.value_changed.connect(func(x): Config.sfx_volume = x)
	#endregion menu
	
	#region socials
	twitter_button.button_texture = TWITTER_LOGO
	twitter_button.url = "https://x.com/NicoWired"
	social_entries.add_child(twitter_button)

	bsky_button.button_texture = BSKY_LOGO
	bsky_button.url = "https://bsky.app/profile/nicowired.bsky.social"
	social_entries.add_child(bsky_button)

	twitch_button.button_texture = TWITCH_LOGO
	twitch_button.url = "https://www.twitch.tv/nicowired"
	social_entries.add_child(twitch_button)

	discord_button.button_texture = DISCORD_LOGO
	discord_button.url = "https://discord.gg/myjpWtBT4X"
	social_entries.add_child(discord_button)
	#endregion socials

func on_visibility_changed() -> void:
	get_tree().paused = visible
	if not visible:
		Config.save_settings()
