extends Node

signal locale_changed(locale: String)

const DEFAULT_LOCALE := "zh-TW"
const SAVE_PATH := "user://language.cfg"
const WEB_STORAGE_KEY := "wenhai-battle.locale"
const CATALOG_PATHS := {
	"zh-TW": "res://localization/zh-TW.json",
}

var _catalogs: Dictionary = {}
var _locale := DEFAULT_LOCALE
var save_succeeded := true

func _ready() -> void:
	for locale: String in CATALOG_PATHS:
		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(CATALOG_PATHS[locale]))
		if not parsed is Dictionary:
			push_error("I18n: invalid catalog " + locale)
			return
		_catalogs[locale] = parsed
	_locale = DEFAULT_LOCALE
	TranslationServer.set_locale(_locale)

func t(key: String, placeholders: Dictionary = {}) -> String:
	var active: Dictionary = _catalogs.get(_locale, {})
	var result := str(active.get(key, key))
	for token: Variant in placeholders:
		result = result.replace("{%s}" % str(token), str(placeholders[token]))
	return result

func get_locale() -> String:
	return _locale

func set_locale(locale: String) -> bool:
	# This game is deliberately pinned to Traditional Chinese.
	if locale != DEFAULT_LOCALE:
		return false
	_locale = DEFAULT_LOCALE
	TranslationServer.set_locale(_locale)
	locale_changed.emit(_locale)
	return true

func catalog_keys(locale: String) -> Array:
	return (_catalogs.get(locale, {}) as Dictionary).keys()

func _initial_locale() -> String:
	return DEFAULT_LOCALE

static func locale_for_system(_system_locale: String) -> String:
	return DEFAULT_LOCALE
