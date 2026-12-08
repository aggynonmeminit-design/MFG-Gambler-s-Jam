extends Node

var Levels : Dictionary[String, PackedScene] = {
	"Debug Level"     : preload("uid://dnw61khfyvvna")
}

var SFX    : Dictionary[String, SoundData] = {
	"Bounce"          : preload("uid://dgre6nldlv1m6"),
	"Box Breaking"    : preload("uid://cb5kknp8db8ax"),
	"Plin"            : preload("uid://ctgevthx7muxl"),
	"Swoosh"          : preload("uid://dr8a8c7xg7o0m")
	
}

var Objects : Dictionary[String, PackedScene] = {
	"UFO":            preload("uid://bypr145f3jcgb"),
	"Spring":         preload("uid://duknevmdmgrtx"),
}
