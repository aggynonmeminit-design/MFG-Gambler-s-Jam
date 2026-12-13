extends Node

var Levels : Dictionary[String, PackedScene] = {
	#"Debug Level" : preload("uid://dnw61khfyvvna"),
	"Level 1": preload("uid://riqaeh6gwfu"),
	"Level 2": preload("uid://dn0lsj61qp5kv"),
	"Level 3": preload("uid://7e8a4ffaoju4"),
	"Level 4": preload("uid://dvpwnfdbleg00"),
	"Level 5": preload("uid://durvbbesqlxqh"),
	"Level 6": preload("uid://rouro312gbj3"),
	"Level 7": preload("uid://0gb5x0b2xtq6"),
	"Level 8": preload("uid://dunpogbu4874x"),
	"Level 9": preload("uid://drmxdbsscfb0q"),
	"Level 10": preload("uid://cgug3nl06n64c"),
}

## "<Level>" : [SlotConfig(0), SlotConfig(1), SlotConfig(2) ..., SlotConfig(N), <amount(0)>, <amount(1)>, <amount(2)>, ..., amount(N)>]. [br]
## [br]- SlotConfig é um Resource, coloque quantos quiser dentro do array, a função para de gerar slots quanto detectar um int;[br]- <amount> é um int que armazena a quantidade de coisas que podem ser usadas naquele <Level> específico.[br]- Caso tenha <amount> ou <SlotConfig> com quantidades iguais, sempre gera a menor quantidade: [br]	-> Ex1: tem 3 SlotConfig e 2 <amount>: gera 2 Slots;[br]	-> Ex2: 1 SlotConfig e 5 <amount>: gera 1 Slot.
var Level_slot_amount: Dictionary[String, Array] = {
	#"Debug Level": [load("uid://ch8ew7sqcuh81"), load("uid://bft0gk7xy073s"), load("uid://bdbc424oaji77"), load("uid://tb054wu8j4on"), load("uid://l4pbufeipqpq"), 1, 1, 1, 1, 1],
	"Level 1": [load("uid://ch8ew7sqcuh81"), load("uid://l4pbufeipqpq"), load("uid://tb054wu8j4on"), 1, 1, 1],
	"Level 2": [load("uid://bft0gk7xy073s"), load("uid://tb054wu8j4on"), 1, 1],
	"Level 3": [load("uid://ch8ew7sqcuh81"), load("uid://l4pbufeipqpq"), load("uid://bft0gk7xy073s"), load("uid://tb054wu8j4on"), 1, 1, 1, 1],
	"Level 4": [load("uid://l4pbufeipqpq"), load("uid://bft0gk7xy073s"), load("uid://tb054wu8j4on"), 1, 1, 1],
	"Level 5": [load("uid://ch8ew7sqcuh81"), load("uid://l4pbufeipqpq"), load("uid://tb054wu8j4on"), 1, 1, 1],
	"Level 6": [load("uid://bdbc424oaji77"), 1],
	"Level 7": [load("uid://ch8ew7sqcuh81"), load("uid://bdbc424oaji77"), load("uid://l4pbufeipqpq"), load("uid://tb054wu8j4on"), 1, 1, 1, 1],
	"Level 8": [load("uid://ch8ew7sqcuh81"), load("uid://bdbc424oaji77"), load("uid://l4pbufeipqpq"), load("uid://bft0gk7xy073s"), load("uid://tb054wu8j4on"), 1, 1, 1, 1, 1],
	"Level 9": [load("uid://ch8ew7sqcuh81"), load("uid://bdbc424oaji77"), load("uid://l4pbufeipqpq"), load("uid://bft0gk7xy073s"), load("uid://tb054wu8j4on"), 1, 1, 1, 1, 1],
	"Level 10": [load("uid://ch8ew7sqcuh81"), load("uid://bdbc424oaji77"), load("uid://l4pbufeipqpq"), load("uid://bft0gk7xy073s"), load("uid://tb054wu8j4on"), 2, 2, 2, 2, 2],
}

var SFX    : Dictionary[String, SoundData] = {
	"Bounce"          : preload("uid://dgre6nldlv1m6"),
	"Box Breaking"    : preload("uid://cb5kknp8db8ax"),
	"Plin"            : preload("uid://ctgevthx7muxl"),
	"Swoosh"          : preload("uid://dr8a8c7xg7o0m"),
	"Click"           : preload("uid://re65iggw3gt4"),
	"TabSwitch"       : preload("uid://br36y1nfxiucs"),
	"Win"             : preload("uid://cn6ga2vg45jn"),
}

var Objects : Dictionary[String, PackedScene] = {
	"UFO":            preload("uid://bypr145f3jcgb"),
	"Spring":         preload("uid://duknevmdmgrtx"),
	"Air Kick":       preload("uid://b5gq137rf143v")
}
