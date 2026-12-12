extends Node

var Levels : Dictionary[String, PackedScene] = {
	"Debug Level"     : preload("uid://dnw61khfyvvna")
}

## "<Level>" : [SlotConfig(0), SlotConfig(1), SlotConfig(2) ..., SlotConfig(N), <amount(0)>, <amount(1)>, <amount(2)>, ..., amount(N)>]. [br]
## [br]- SlotConfig é um Resource, coloque quantos quiser dentro do array, a função para de gerar slots quanto detectar um int;[br]- <amount> é um int que armazena a quantidade de coisas que podem ser usadas naquele <Level> específico.[br]- Caso tenha <amount> ou <SlotConfig> com quantidades iguais, sempre gera a menor quantidade: [br]	-> Ex1: tem 3 SlotConfig e 2 <amount>: gera 2 Slots;[br]	-> Ex2: 1 SlotConfig e 5 <amount>: gera 1 Slot.
var Level_slot_amount: Dictionary[String, Array] = {
	"Debug Level": [load("uid://bft0gk7xy073s"), load("uid://bdbc424oaji77"), load("uid://tb054wu8j4on"), load("uid://l4pbufeipqpq"), 1, 1, 1, 1]
}

var SFX    : Dictionary[String, SoundData] = {
	"Bounce"          : preload("uid://dgre6nldlv1m6"),
	"Box Breaking"    : preload("uid://cb5kknp8db8ax"),
	"Plin"            : preload("uid://ctgevthx7muxl"),
	"Swoosh"          : preload("uid://dr8a8c7xg7o0m"),
	"Click"           : preload("uid://re65iggw3gt4"),
	"TabSwitch"       : preload("uid://br36y1nfxiucs")
}

var Objects : Dictionary[String, PackedScene] = {
	"UFO":            preload("uid://bypr145f3jcgb"),
	"Spring":         preload("uid://duknevmdmgrtx"),
	"Air Kick":       preload("uid://b5gq137rf143v")
}
