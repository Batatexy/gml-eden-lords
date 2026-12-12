// Todos os ataques aéreos
enum itemTypesEnum {
	CURE,
}

enum itemsEnum {
	ESTUS,
	STONE1,
	STONE2,
	STONE3,
}
global.itemsArray = [
	CureItem(0, "HEAL", 1, 42, SprHeal1),
	CureItem(1, "LIGHT HEAL", 0.05, 600, SprHeal2),
	CureItem(2, "MEDIUM HEAL", 0.05, 1000, SprHeal3),
	CureItem(3, "LARGE HEAL", 0.05, 1500, SprHeal4),
]

function CureItem(id, name, heal = 1, timer = 42, sprite = SprBottle) {
	return {
		id: id,
		name: name,
		type: itemTypesEnum.CURE,
		amount: heal,
		timer: timer,
		sprite: sprite
	}
}