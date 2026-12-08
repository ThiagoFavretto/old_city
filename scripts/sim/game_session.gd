class_name GameSession
extends RefCounted
## Como o jogo foi aberto pelo menu inicial (pedido do Thiago, 2026-12-08): qual save usar e se é o modo Teste IA.
## "continue" = carrega o save do jogador; "new" = começa do zero no save do jogador (apaga o anterior);
## "test" = save separado da IA, com construção livre e tempos instantâneos; "" = sem save (testes sem janela).

const PLAYER_SAVE := "user://city_save.json"
const TEST_SAVE := "user://ai_test_save.json"

static var mode := ""
## O menu já apareceu nesta execução (com a ponte, só a primeira abertura pula direto para o Teste IA).
static var menu_seen := false


## Modo valendo agora. Com a ponte de depuração ligada (-- --game-bridge) e sem passar pelo menu,
## o jogo abre sempre no Teste IA, para a IA nunca mexer no save do Thiago.
static func resolved_mode() -> String:
	if mode == "" and bridge_on():
		return "test"
	return mode


static func bridge_on() -> bool:
	return OS.is_debug_build() and OS.get_cmdline_user_args().has("--game-bridge")


static func has_player_save() -> bool:
	return FileAccess.file_exists(PLAYER_SAVE) or FileAccess.file_exists(PLAYER_SAVE + ".bak")
