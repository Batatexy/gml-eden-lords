// Pegar nome do objeto + ID | ex: [ObjPlayer(100185)]
function GetObject() { return object_get_name(object_index) + "(" + string(real(id)) + ")" }

function GetSettings() { return "settings.ini" }
function GetCreateObjects() { return "createObjects" }

// Selecionar o arquivo
function GetSlot() { return "slot" + string(global.settings.slot) + ".sav" }

////////////////////////////////////////////////////////////////////////////////////////////

// Salvamento das configurações
function SaveSettings() {
	ini_open(GetSettings())
	ini_write_real("parameters", "slot", global.settings.slot)
	ini_write_real("parameters", "shake", global.settings.shake)
	ini_close()
}

function LoadSetting(name, defaultValue) {
	ini_open(GetSettings())
	var f = ini_read_real("parameters", name, defaultValue)
	ini_close()
	return f
}

////////////////////////////////////////////////////////////////////////////////////////////

// Salvamento de variáveis comuns de vários objetos
function SaveReal(name, value) {
	ini_open(GetSlot())
	ini_write_real(GetObject(), name, value)
	ini_close()
}

function SaveString(name, value) {
	ini_open(GetSlot())
	ini_write_string(GetObject(), name, json_stringify(value))
	ini_close()
}

function LoadReal(name, defaultValue) {
	ini_open(GetSlot())
	var f = ini_read_real(GetObject(), name, defaultValue)
	ini_close()
	return f
}

function LoadString(name, defaultValue) {
	ini_open(GetSlot())
	var f = ini_read_string(GetObject(), name, json_stringify(defaultValue))
	ini_close()
	return json_parse(f)
}

////////////////////////////////////////////////////////////////////////////////////////////

// Salvar especificamente o array de objetos dinamicos a serem criados
function SaveCreateObjects(name, value) {
	ini_open(GetSlot())
	ini_write_string(GetCreateObjects(), name, json_stringify(value))
	ini_close()
}

function LoadCreateObjects(name, defaultValue) {
	ini_open(GetSlot())
	var f = ini_read_string(GetCreateObjects(), name, json_stringify(defaultValue))
	ini_close()
	return json_parse(f)
}