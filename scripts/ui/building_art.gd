class_name BuildingArt
extends RefCounted
## Desenhos provisórios das construções e das abas da loja, feitos no código até existir arte final.
## Chame dentro do _draw() do nó, depois de draw_set_transform(centro, 0, escala).
## Desenhado para caber num raio de ~20 px.


static func draw(ci: CanvasItem, kind: String) -> void:
	match kind:
		"house": _house(ci)
		"business": _business(ci)
		"decoration": _decoration(ci)
		"farm": _farm(ci)
		"boat": _boat(ci)
		"public": _public(ci)
		"plot": _plot(ci)
		"buoy": _buoy(ci)
		"road": _road(ci)
		"barricade": _barricade(ci)
		"sidewalk": _sidewalk(ci)
		"trail": _trail(ci)
		"candy_stall": _candy_stall(ci)
		"cherry_park": _cherry_park(ci)
		"chicken_topiary": _chicken_topiary(ci)
		"rabbit_topiary": _rabbit_topiary(ci)
		"white_fence": _white_fence(ci)
		"hedge": _hedge(ci)
		"plant_pot": _plant_pot(ci)
		"flower_pot": _flower_pot(ci)
		"sun_lounger": _sun_lounger(ci)
		"flagpole": _flagpole(ci)
		"beach_umbrella": _beach_umbrella(ci)
		"bench": _bench(ci)
		"phone_booth": _phone_booth(ci)
		"tree": _tree(ci)
		"well": _well(ci)
		"wood_gate": _wood_gate(ci)
		"bus_stop": _bus_stop(ci)
		"rock": _rock(ci)
		"coconut_cart": _coconut_cart(ci)
		"square_fountain": _square_fountain(ci)
		"rocks_palms": _rocks_palms(ci)
		"fountain_lake": _fountain_lake(ci)
		"tree_plaza": _tree_plaza(ci)
		"expansion": _expansion(ci)
		"permit": _permit(ci)
		"tree_pine": _obstacle_pine(ci)
		"tree_round": _obstacle_round(ci)
		"tree_slim": _obstacle_slim(ci)
		"city_hall": _city_hall(ci)
		"chocolate_fountain": _chocolate_fountain(ci)
		"post_office": _post_office(ci)
		"fire_station": _fire_station(ci)
		"emergency_room": _emergency_room(ci)
		"school": _school(ci)
		"radio_station": _radio_station(ci)
		"police_station": _police_station(ci)
		"sun_ray_boat": _sun_ray_boat(ci)
		"atlantis_boat": _atlantis_boat(ci)
		"sea_queen_boat": _sea_queen_boat(ci)
		"street_market": _street_market(ci)
		"hot_dog_cart": _hot_dog_cart(ci)
		"lifeguard_tower": _lifeguard_tower(ci)
		"araucaria": _araucaria(ci)
		"palm_tree": _palm_tree(ci)
		"shrub": _shrub(ci)
		"willow": _willow(ci)
		"flower_bed": _flower_bed(ci)
		"gazebo": _gazebo(ci)
		"waterfall_rocks": _waterfall_rocks(ci)
		"horse": _horse(ci)
		"cow": _cow(ci)
		"crab": _crab(ci)
		"pelican": _pelican(ci)
		"chicken": _chicken(ci)
		"tomato": _tomato(ci)
		"melon": _melon(ci)
		"pineapple": _pineapple(ci)
		"potato": _potato(ci)
		"cocoa": _cocoa(ci)
		"soy": _soy(ci)
		"corn": _corn(ci)
		"carrot": _carrot(ci)
		"pepper": _pepper(ci)
		"strawberry": _strawberry(ci)
		"sugar_cane": _sugar_cane(ci)
		"watermelon": _watermelon(ci)
		"cotton": _cotton(ci)
		"roses": _roses(ci)
		"mushrooms": _mushrooms(ci)
		"coffee": _coffee(ci)
		"small_silo": _small_silo(ci)
		"silo": _silo(ci)
		"wood_barn": _wood_barn(ci)
		"luxury_barn": _luxury_barn(ci)
		"barn": _barn(ci)
		"mayor_house": _mayor_house(ci)
		"cafe": _cafe(ci)
		"snack_bar": _snack_bar(ci)
		"greengrocer": _greengrocer(ci)
		"bakery": _bakery(ci)
		"sports_store": _sports_store(ci)
		"ice_cream_shop": _ice_cream_shop(ci)
		"baby_store": _baby_store(ci)
		"chocolate_shop": _chocolate_shop(ci)
		"shoe_store": _shoe_store(ci)
		"pet_shop": _pet_shop(ci)
		"sushi_bar": _sushi_bar(ci)
		"juice_bar": _juice_bar(ci)
		"cocktail_bar": _cocktail_bar(ci)
		"pool_hall": _pool_hall(ci)
		"jewelry_store": _jewelry_store(ci)
		"flip_flop_store": _flip_flop_store(ci)
		"cinema": _cinema(ci)
		"family_house": _family_house(ci)
		"contemporary_house": _contemporary_house(ci)
		"townhouse": _townhouse(ci)
		"country_house": _country_house(ci)
		"simple_building": _simple_building(ci)
		"suburb_house": _suburb_house(ci)
		"neighborhood_building": _neighborhood_building(ci)
		"summer_house": _summer_house(ci)
		"brooklyn_house": _brooklyn_house(ci)
		"balcony_building": _balcony_building(ci)
		"pool_tower": _pool_tower(ci)
		"stilt_house": _stilt_house(ci)
		"beach_house": _beach_house(ci)
		"beachfront_condo": _beachfront_condo(ci)
		"love_hotel": _love_hotel(ci)
		"hotel": _hotel(ci)
		"garden_tower": _garden_tower(ci)
		"lookout_residential": _lookout_residential(ci)
		"downtown_building": _downtown_building(ci)
		"sail_tower": _sail_tower(ci)
		_: _unknown(ci)


static func _road(ci: CanvasItem) -> void:
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -12), Vector2(22, 0), Vector2(0, 12), Vector2(-22, 0)]), Color("5a5a62"))
	for i in 3:
		var t := 0.2 + i * 0.3
		var p := Vector2(-11, -6).lerp(Vector2(11, 6), t)
		ci.draw_line(p, p + Vector2(4, 2.2), Color("fff59d"), 2.0)


static func _barricade(ci: CanvasItem) -> void:
	for x in [-14.0, 11.0]:
		ci.draw_rect(Rect2(x, -4, 3, 18), Color("5d4037"))
	var board := PackedVector2Array([Vector2(-17, -10), Vector2(17, -10), Vector2(17, 2), Vector2(-17, 2)])
	ci.draw_colored_polygon(board, Color.WHITE)
	for i in 4:
		var x := -17.0 + i * 9.0
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x, 2), Vector2(x + 4.5, -10), Vector2(x + 9, -10), Vector2(x + 4.5, 2)]), Color("ef6c00"))
	var closed := board.duplicate()
	closed.append(board[0])
	ci.draw_polyline(closed, Color("3e2723"), 1.5)
	ci.draw_circle(Vector2(-12, -13), 2.5, Color("ffeb3b"))
	ci.draw_circle(Vector2(12, -13), 2.5, Color("ffeb3b"))


static func _barn(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-16, -4), Vector2(-10, -16), Vector2(10, -16), Vector2(16, -4), Vector2(16, 16), Vector2(-16, 16)]), Color("c62828"))
	_outline(ci, PackedVector2Array([Vector2(-18, -3), Vector2(-11, -18), Vector2(11, -18), Vector2(18, -3)]), Color("eceff1"))
	ci.draw_rect(Rect2(-8, 3, 16, 13), Color("8e2420"))
	ci.draw_line(Vector2(-8, 3), Vector2(8, 16), Color.WHITE, 1.5)
	ci.draw_line(Vector2(8, 3), Vector2(-8, 16), Color.WHITE, 1.5)
	ci.draw_rect(Rect2(-4, -12, 8, 6), Color("fff59d"))


static func _mayor_house(ci: CanvasItem) -> void:
	# Sobrado de paredes claras, telhado vinho, pórtico com colunas brancas e jardim ao lado.
	var garden := PackedVector2Array([Vector2(10, 10), Vector2(23, 10), Vector2(23, 17), Vector2(10, 17)])
	ci.draw_colored_polygon(garden, Color("66bb6a"))
	ci.draw_circle(Vector2(19, 6), 5.0, Color("388e3c"))
	ci.draw_circle(Vector2(14, 14), 2.0, Color("f06292"))
	ci.draw_circle(Vector2(20, 14), 2.0, Color("fff176"))
	_outline(ci, PackedVector2Array([Vector2(-17, -10), Vector2(11, -10), Vector2(11, 17), Vector2(-17, 17)]), Color("f5ede0"))
	_outline(ci, PackedVector2Array([Vector2(-20, -8), Vector2(-3, -21), Vector2(14, -8)]), Color("8e2430"))
	ci.draw_line(Vector2(-17, 3), Vector2(11, 3), Color("d7ccc8"), 1.5)
	for x in [-14.0, 4.0]:
		ci.draw_rect(Rect2(x, -6, 5, 6), Color("81d4fa"))
	# Pórtico: frontão claro sobre duas colunas brancas, com a porta ao fundo.
	ci.draw_rect(Rect2(-6, 7, 6, 10), Color("6d4c41"))
	_outline(ci, PackedVector2Array([Vector2(-11, 7), Vector2(-3, 1), Vector2(5, 7)]), Color("eeeeee"))
	for x in [-10.0, 2.0]:
		ci.draw_rect(Rect2(x, 7, 3, 10), Color.WHITE)
		ci.draw_rect(Rect2(x, 7, 3, 10), Color("9e9e9e"), false, 1.0)
	ci.draw_rect(Rect2(-12, 16, 18, 2), Color("bdbdbd"))


static func _family_house(ci: CanvasItem) -> void:
	# Casa maior que a simples: telhado azul com água-furtada, varanda e cerquinha branca.
	_outline(ci, PackedVector2Array([Vector2(-18, -4), Vector2(14, -4), Vector2(14, 15), Vector2(-18, 15)]), Color("fffde7"))
	_outline(ci, PackedVector2Array([Vector2(-21, -2), Vector2(-9, -18), Vector2(5, -18), Vector2(17, -2)]), Color("1e88e5"))
	_outline(ci, PackedVector2Array([Vector2(-6, -9), Vector2(-2, -15), Vector2(2, -9)]), Color("90caf9"))
	ci.draw_rect(Rect2(-4, -9, 4, 4), Color("81d4fa"))
	ci.draw_rect(Rect2(-15, 2, 7, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(5, 2, 7, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(-5, 5, 7, 10), Color("6d4c41"))
	ci.draw_rect(Rect2(-8, 3, 13, 2), Color("1565c0"))
	for x in [-20.0, -15.0, 14.0, 19.0]:
		ci.draw_rect(Rect2(x, 10, 2, 7), Color.WHITE)
	ci.draw_line(Vector2(-21, 12), Vector2(-13, 12), Color.WHITE, 1.5)
	ci.draw_line(Vector2(13, 12), Vector2(22, 12), Color.WHITE, 1.5)
	ci.draw_circle(Vector2(20, 4), 4.0, Color("43a047"))


static func _contemporary_house(ci: CanvasItem) -> void:
	# Casa moderna: dois volumes retos, telhado plano, vidraças grandes e um deck de madeira.
	_outline(ci, PackedVector2Array([Vector2(-18, -6), Vector2(4, -6), Vector2(4, 15), Vector2(-18, 15)]), Color("eceff1"))
	_outline(ci, PackedVector2Array([Vector2(4, -16), Vector2(18, -16), Vector2(18, 15), Vector2(4, 15)]), Color("455a64"))
	ci.draw_rect(Rect2(-20, -9, 26, 3), Color("263238"))
	ci.draw_rect(Rect2(2, -19, 18, 3), Color("263238"))
	ci.draw_rect(Rect2(-15, -1, 15, 9), Color("4fc3f7"))
	ci.draw_line(Vector2(-7.5, -1), Vector2(-7.5, 8), Color("eceff1"), 1.0)
	ci.draw_rect(Rect2(7, -11, 8, 12), Color("81d4fa"))
	ci.draw_rect(Rect2(8, 5, 6, 10), Color("8d6e63"))
	ci.draw_rect(Rect2(-18, 13, 22, 3), Color("a1887f"))
	ci.draw_circle(Vector2(-21, 10), 3.5, Color("43a047"))


static func _townhouse(ci: CanvasItem) -> void:
	# Sobrado: casa de dois andares, telhado verde, sacada no andar de cima.
	_outline(ci, PackedVector2Array([Vector2(-14, -12), Vector2(14, -12), Vector2(14, 16), Vector2(-14, 16)]), Color("ffe0b2"))
	_outline(ci, PackedVector2Array([Vector2(-18, -10), Vector2(0, -24), Vector2(18, -10)]), Color("2e7d32"))
	ci.draw_line(Vector2(-14, 2), Vector2(14, 2), Color("8d6e63"), 1.5)
	ci.draw_rect(Rect2(-10, -8, 6, 7), Color("81d4fa"))
	ci.draw_rect(Rect2(4, -8, 6, 7), Color("81d4fa"))
	ci.draw_rect(Rect2(-12, -2, 24, 2), Color("5d4037"))
	ci.draw_rect(Rect2(-10, 6, 6, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(2, 5, 7, 11), Color("6d4c41"))
	ci.draw_circle(Vector2(-18, 12), 3.5, Color("43a047"))


static func _country_house(ci: CanvasItem) -> void:
	# Casa de chácara: casa de madeira larga e baixa, telhado de telha, varanda e árvore ao lado.
	_outline(ci, PackedVector2Array([Vector2(-20, -2), Vector2(12, -2), Vector2(12, 15), Vector2(-20, 15)]), Color("bcaaa4"))
	_outline(ci, PackedVector2Array([Vector2(-23, 0), Vector2(-14, -14), Vector2(6, -14), Vector2(15, 0)]), Color("d84315"))
	for x in [-17.0, -11.0, -5.0, 1.0, 7.0]:
		ci.draw_line(Vector2(x, -2), Vector2(x, 15), Color("8d6e63"), 1.0)
	ci.draw_rect(Rect2(-16, 3, 7, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(1, 3, 7, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(-7, 5, 7, 10), Color("5d4037"))
	ci.draw_rect(Rect2(-22, 13, 36, 3), Color("8d6e63"))
	ci.draw_rect(Rect2(17, 2, 3, 13), Color("6d4c41"))
	ci.draw_circle(Vector2(18.5, -1), 7.0, Color("388e3c"))


static func _simple_building(ci: CanvasItem) -> void:
	# Edifício simples: prédio baixo de apartamentos, quatro andares de janelas e caixa d água no topo.
	_outline(ci, PackedVector2Array([Vector2(-14, -26), Vector2(14, -26), Vector2(14, 16), Vector2(-14, 16)]), Color("ffccbc"))
	ci.draw_rect(Rect2(-16, -29, 32, 3), Color("6d4c41"))
	ci.draw_rect(Rect2(4, -35, 7, 6), Color("90a4ae"))
	for row in 4:
		for col in 3:
			ci.draw_rect(Rect2(-11 + col * 8, -22 + row * 8, 5, 5), Color("81d4fa"))
	ci.draw_rect(Rect2(-4, 9, 8, 7), Color("5d4037"))
	ci.draw_rect(Rect2(-6, 7, 12, 2), Color("8d6e63"))


static func _suburb_house(ci: CanvasItem) -> void:
	# Casa do subúrbio: casa amarela com garagem ao lado, telhado cinza e caixa de correio.
	_outline(ci, PackedVector2Array([Vector2(-18, -2), Vector2(4, -2), Vector2(4, 15), Vector2(-18, 15)]), Color("fff176"))
	_outline(ci, PackedVector2Array([Vector2(-21, 0), Vector2(-7, -16), Vector2(7, 0)]), Color("607d8b"))
	_outline(ci, PackedVector2Array([Vector2(4, 2), Vector2(18, 2), Vector2(18, 15), Vector2(4, 15)]), Color("fff9c4"))
	ci.draw_rect(Rect2(3, -1, 16, 3), Color("607d8b"))
	ci.draw_rect(Rect2(6, 6, 10, 9), Color("cfd8dc"))
	for y in [8.0, 10.5, 13.0]:
		ci.draw_line(Vector2(6, y), Vector2(16, y), Color("90a4ae"), 1.0)
	ci.draw_rect(Rect2(-15, 3, 6, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(-6, 5, 7, 10), Color("6d4c41"))
	ci.draw_line(Vector2(22, 8), Vector2(22, 15), Color("5d4037"), 1.5)
	ci.draw_rect(Rect2(20, 5, 5, 4), Color("e53935"))


static func _neighborhood_building(ci: CanvasItem) -> void:
	# Edifício de bairro: prédio largo de tijolo, cinco andares, varandinhas e toldo na entrada.
	_outline(ci, PackedVector2Array([Vector2(-18, -30), Vector2(18, -30), Vector2(18, 16), Vector2(-18, 16)]), Color("bf6f4a"))
	ci.draw_rect(Rect2(-20, -33, 40, 3), Color("4e342e"))
	for row in 5:
		for col in 4:
			ci.draw_rect(Rect2(-15 + col * 8, -27 + row * 7, 5, 4), Color("b3e5fc"))
		ci.draw_line(Vector2(-16, -22 + row * 7), Vector2(16, -22 + row * 7), Color("efebe9"), 1.0)
	ci.draw_rect(Rect2(-4, 9, 8, 7), Color("3e2723"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-7, 6), Vector2(7, 6), Vector2(8, 9), Vector2(-8, 9)]), Color("1565c0"))


static func _summer_house(ci: CanvasItem) -> void:
	# Casa de veraneio: casa baixa e larga, terraço com guarda-sol e piscina na frente.
	_outline(ci, PackedVector2Array([Vector2(-20, -8), Vector2(16, -8), Vector2(16, 8), Vector2(-20, 8)]), Color("ffb74d"))
	ci.draw_rect(Rect2(-22, -11, 40, 3), Color("fafafa"))
	ci.draw_rect(Rect2(-16, -4, 26, 6), Color("4fc3f7"))
	ci.draw_rect(Rect2(10, 0, 5, 8), Color("6d4c41"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-8, -18), Vector2(-2, -23), Vector2(4, -18)]), Color("fff8e1"))
	ci.draw_line(Vector2(-2, -18), Vector2(-2, -11), Color("8d6e63"), 1.2)
	_outline(ci, PackedVector2Array([Vector2(-18, 10), Vector2(4, 10), Vector2(4, 17), Vector2(-18, 17)]), Color("29b6f6"), Color("e0e0e0"))
	ci.draw_circle(Vector2(12, 13), 3.0, Color("43a047"))


static func _brooklyn_house(ci: CanvasItem) -> void:
	# Casa Brooklyn: prédio estreito de tijolo, janelas com peitoril branco e escada de incêndio.
	_outline(ci, PackedVector2Array([Vector2(-12, -30), Vector2(12, -30), Vector2(12, 16), Vector2(-12, 16)]), Color("a1574a"))
	ci.draw_rect(Rect2(-14, -33, 28, 3), Color("5d4037"))
	for row in 5:
		for col in 3:
			ci.draw_rect(Rect2(-9 + col * 7, -26 + row * 8, 4, 5), Color("263238"))
			ci.draw_rect(Rect2(-10 + col * 7, -21 + row * 8, 6, 1), Color.WHITE)
	ci.draw_line(Vector2(13, -24), Vector2(13, 8), Color("37474f"), 1.5)
	ci.draw_rect(Rect2(-4, 9, 8, 7), Color("3e2723"))


static func _balcony_building(ci: CanvasItem) -> void:
	# Prédio de sacadas (nome a definir): tijolo escuro, três andares, sacadas com grade.
	_outline(ci, PackedVector2Array([Vector2(-16, -24), Vector2(16, -24), Vector2(16, 16), Vector2(-16, 16)]), Color("8d4b3c"))
	ci.draw_rect(Rect2(-18, -27, 36, 3), Color("bdbdbd"))
	for row in 3:
		var y := -20 + row * 12
		ci.draw_rect(Rect2(-12, y, 5, 7), Color("263238"))
		ci.draw_rect(Rect2(7, y, 5, 7), Color("263238"))
		ci.draw_rect(Rect2(-4, y, 8, 7), Color("37474f"))
		ci.draw_line(Vector2(-6, y + 8), Vector2(6, y + 8), Color("eceff1"), 1.5)
	ci.draw_rect(Rect2(-3, 9, 6, 7), Color("3e2723"))


static func _pool_tower(ci: CanvasItem) -> void:
	# Torre com piscina (nome a definir): prédio alto e fino com piscina e telhado no topo.
	_outline(ci, PackedVector2Array([Vector2(-11, -34), Vector2(11, -34), Vector2(11, 16), Vector2(-11, 16)]), Color("ffcc80"))
	_outline(ci, PackedVector2Array([Vector2(-15, -40), Vector2(15, -40), Vector2(15, -34), Vector2(-15, -34)]), Color("8d6e63"))
	ci.draw_rect(Rect2(-12, -46, 13, 6), Color("4fc3f7"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(2, -40), Vector2(8, -48), Vector2(15, -40)]), Color("6d4c41"))
	for row in 5:
		ci.draw_rect(Rect2(-8, -29 + row * 8, 16, 4), Color("b3e5fc"))
		ci.draw_line(Vector2(-12, -24 + row * 8), Vector2(12, -24 + row * 8), Color("e65100"), 1.2)
	ci.draw_rect(Rect2(-3, 10, 6, 6), Color("5d4037"))


static func _stilt_house(ci: CanvasItem) -> void:
	# Casa de palafita: cabana de madeira sobre estacas, com deque e escadinha.
	for x in [-14.0, -4.0, 6.0, 14.0]:
		ci.draw_rect(Rect2(x, 4, 2, 12), Color("5d4037"))
	ci.draw_rect(Rect2(-18, 2, 36, 3), Color("a1887f"))
	_outline(ci, PackedVector2Array([Vector2(-13, -10), Vector2(9, -10), Vector2(9, 2), Vector2(-13, 2)]), Color("bc8f5f"))
	_outline(ci, PackedVector2Array([Vector2(-17, -8), Vector2(-2, -21), Vector2(13, -8)]), Color("8d6e63"))
	ci.draw_rect(Rect2(-9, -6, 6, 5), Color("81d4fa"))
	ci.draw_rect(Rect2(1, -7, 5, 9), Color("4e342e"))
	for i in 3:
		ci.draw_line(Vector2(14 + i * 2, 5 + i * 4), Vector2(18 + i * 2, 5 + i * 4), Color("8d6e63"), 1.5)


static func _beach_house(ci: CanvasItem) -> void:
	# Casa de praia: dois andares de madeira e vidro, terraço com plantas e deque com espreguiçadeiras.
	_outline(ci, PackedVector2Array([Vector2(-16, -6), Vector2(12, -6), Vector2(12, 12), Vector2(-16, 12)]), Color("a1887f"))
	_outline(ci, PackedVector2Array([Vector2(-10, -22), Vector2(10, -22), Vector2(10, -6), Vector2(-10, -6)]), Color("90caf9"))
	ci.draw_rect(Rect2(-12, -25, 24, 3), Color("6d4c41"))
	ci.draw_rect(Rect2(-18, -8, 32, 2), Color("eceff1"))
	ci.draw_rect(Rect2(-13, -2, 10, 10), Color("b3e5fc"))
	ci.draw_rect(Rect2(1, 0, 6, 12), Color("5d4037"))
	ci.draw_circle(Vector2(6, -11), 2.5, Color("43a047"))
	ci.draw_circle(Vector2(9, -11), 2.5, Color("43a047"))
	ci.draw_rect(Rect2(-20, 12, 36, 4), Color("bcaaa4"))
	ci.draw_line(Vector2(-14, 11), Vector2(-6, 11), Color("fff8e1"), 2.0)


static func _beachfront_condo(ci: CanvasItem) -> void:
	# Condomínio à beira-mar: torre branca de cantos curvos, faixas de vidro, coqueiro no topo.
	_outline(ci, PackedVector2Array([Vector2(-14, -40), Vector2(8, -40), Vector2(14, -34), Vector2(14, 16), Vector2(-14, 16)]), Color("fafafa"))
	for row in 7:
		ci.draw_rect(Rect2(-11, -35 + row * 7, 22, 4), Color("4fc3f7"))
	ci.draw_line(Vector2(-4, -40), Vector2(-4, -48), Color("6d4c41"), 1.5)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-10, -47), Vector2(-4, -50), Vector2(2, -47), Vector2(-4, -46)]), Color("43a047"))
	ci.draw_rect(Rect2(-6, 9, 12, 7), Color("455a64"))


static func _love_hotel(ci: CanvasItem) -> void:
	# Hotel L'Amour: sobrado de pedra clara, telhado azul de mansarda, toldo vermelho e coração na fachada.
	_outline(ci, PackedVector2Array([Vector2(-20, -10), Vector2(20, -10), Vector2(20, 16), Vector2(-20, 16)]), Color("eceff1"))
	_outline(ci, PackedVector2Array([Vector2(-22, -10), Vector2(-16, -22), Vector2(16, -22), Vector2(22, -10)]), Color("1e5aa8"))
	for x in [-14.0, -2.0, 10.0]:
		ci.draw_rect(Rect2(x, -19, 5, 6), Color("90caf9"))
		ci.draw_rect(Rect2(x, -4, 5, 6), Color("455a64"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-7, 6), Vector2(7, 6), Vector2(9, 10), Vector2(-9, 10)]), Color("c62828"))
	ci.draw_rect(Rect2(-3, 10, 6, 6), Color("4e342e"))
	ci.draw_circle(Vector2(-1.5, -27), 2.5, Color("e91e63"))
	ci.draw_circle(Vector2(1.5, -27), 2.5, Color("e91e63"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-4, -26), Vector2(4, -26), Vector2(0, -21.5)]), Color("e91e63"))


static func _hotel(ci: CanvasItem) -> void:
	# Hotel: duas alas de tijolo com telhado vermelho e um bloco no meio com a entrada.
	for x in [-22.0, 8.0]:
		_outline(ci, PackedVector2Array([Vector2(x, -14), Vector2(x + 14, -14), Vector2(x + 14, 16), Vector2(x, 16)]), Color("ffab91"))
		_outline(ci, PackedVector2Array([Vector2(x - 2, -14), Vector2(x + 7, -22), Vector2(x + 16, -14)]), Color("c62828"))
		for row in 3:
			ci.draw_rect(Rect2(x + 3, -10 + row * 8, 3, 4), Color("81d4fa"))
			ci.draw_rect(Rect2(x + 8, -10 + row * 8, 3, 4), Color("81d4fa"))
	_outline(ci, PackedVector2Array([Vector2(-8, -6), Vector2(8, -6), Vector2(8, 16), Vector2(-8, 16)]), Color("fff3e0"))
	_outline(ci, PackedVector2Array([Vector2(-10, -6), Vector2(0, -13), Vector2(10, -6)]), Color("c62828"))
	ci.draw_rect(Rect2(-3, 8, 6, 8), Color("5d4037"))
	ci.draw_rect(Rect2(-6, 5, 12, 2), Color("1565c0"))


static func _garden_tower(ci: CanvasItem) -> void:
	# Torre dos Jardins: arranha-céu em degraus de vidro, com jardins em cada recuo e antena no alto.
	_outline(ci, PackedVector2Array([Vector2(-18, -6), Vector2(18, -6), Vector2(18, 16), Vector2(-18, 16)]), Color("90a4ae"))
	_outline(ci, PackedVector2Array([Vector2(-12, -26), Vector2(12, -26), Vector2(12, -6), Vector2(-12, -6)]), Color("81d4fa"))
	_outline(ci, PackedVector2Array([Vector2(-7, -44), Vector2(7, -44), Vector2(7, -26), Vector2(-7, -26)]), Color("4fc3f7"))
	ci.draw_line(Vector2(0, -44), Vector2(0, -54), Color("607d8b"), 1.5)
	for p in [Vector2(-15, -7), Vector2(-9, -7), Vector2(9, -7), Vector2(15, -7), Vector2(-9, -27), Vector2(9, -27)]:
		ci.draw_circle(p, 3.0, Color("43a047"))
	for row in 2:
		ci.draw_rect(Rect2(-15, -2 + row * 8, 30, 4), Color("b3e5fc"))
	ci.draw_rect(Rect2(-3, 10, 6, 6), Color("37474f"))


static func _lookout_residential(ci: CanvasItem) -> void:
	# Residencial Mirante: prédio alto de concreto e laranja, sacadas em toda a fachada e mirante no topo.
	_outline(ci, PackedVector2Array([Vector2(-12, -40), Vector2(12, -40), Vector2(12, 16), Vector2(-12, 16)]), Color("ffcc80"))
	for row in 7:
		ci.draw_rect(Rect2(-9, -36 + row * 7, 18, 4), Color("b3e5fc"))
		ci.draw_line(Vector2(-13, -32 + row * 7), Vector2(13, -32 + row * 7), Color("fafafa"), 1.2)
	_outline(ci, PackedVector2Array([Vector2(-8, -46), Vector2(8, -46), Vector2(8, -40), Vector2(-8, -40)]), Color("e64a19"))
	ci.draw_rect(Rect2(-3, 11, 6, 5), Color("4e342e"))


static func _downtown_building(ci: CanvasItem) -> void:
	# Edifício Centro: prédio clássico amarelo-creme com coroamento em degraus e torrinha no topo.
	_outline(ci, PackedVector2Array([Vector2(-12, -32), Vector2(12, -32), Vector2(12, 16), Vector2(-12, 16)]), Color("fff59d"))
	_outline(ci, PackedVector2Array([Vector2(-8, -40), Vector2(8, -40), Vector2(8, -32), Vector2(-8, -32)]), Color("fff176"))
	ci.draw_line(Vector2(0, -40), Vector2(0, -48), Color("8d6e63"), 1.5)
	for row in 6:
		for col in 3:
			ci.draw_rect(Rect2(-9 + col * 7, -28 + row * 6, 4, 4), Color("5c6bc0"))
	ci.draw_rect(Rect2(-4, 9, 8, 7), Color("5d4037"))


static func _sail_tower(ci: CanvasItem) -> void:
	# Torre Vela: torre de vidro em forma de vela, fina no topo, com fonte na entrada.
	_outline(ci, PackedVector2Array([Vector2(-12, 14), Vector2(-6, -24), Vector2(0, -50), Vector2(6, -24), Vector2(12, 14)]), Color("4fc3f7"), Color("37474f"))
	for i in 7:
		var y := 8.0 - i * 7.0
		var w := 11.0 - i * 1.3
		ci.draw_line(Vector2(-w, y), Vector2(w, y), Color("e1f5fe"), 1.2)
	ci.draw_line(Vector2(0, -50), Vector2(0, 14), Color("b0bec5"), 1.0)
	ci.draw_circle(Vector2(0, 16), 4.0, Color("81d4fa"))


static func _cafe(ci: CanvasItem) -> void:
	# Lojinha de tijolo com toldo listrado, vitrine, mesinha na calçada e placa com uma xícara.
	_outline(ci, PackedVector2Array([Vector2(-16, -8), Vector2(12, -8), Vector2(12, 15), Vector2(-16, 15)]), Color("a1574a"))
	ci.draw_rect(Rect2(-17, -12, 30, 4), Color("5d4037"))
	ci.draw_rect(Rect2(-13, 2, 12, 9), Color("ffe0b2"))
	ci.draw_rect(Rect2(-13, 2, 12, 9), Color("4e342e"), false, 1.0)
	ci.draw_rect(Rect2(3, 3, 7, 12), Color("4e342e"))
	for i in 5:
		var x := -18.0 + i * 6.4
		var col := Color("2e7d32") if i % 2 == 0 else Color("fff8e1")
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x, -8), Vector2(x + 6.4, -8), Vector2(x + 6.4, -1), Vector2(x + 3.2, 1), Vector2(x, -1)]), col)
	# Placa com a xícara.
	ci.draw_circle(Vector2(-2, -18), 6.0, Color("fff8e1"))
	ci.draw_arc(Vector2(-2, -18), 6.0, 0, TAU, 16, Color("4e342e"), 1.5)
	ci.draw_rect(Rect2(-5, -19, 6, 4), Color("6d4c41"))
	ci.draw_arc(Vector2(2, -17), 1.6, -PI / 2, PI / 2, 6, Color("6d4c41"), 1.2)
	# Mesinha com guarda-sol do lado de fora.
	ci.draw_line(Vector2(18, 0), Vector2(18, 14), Color("5d4037"), 1.5)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(13, 1), Vector2(18, -5), Vector2(23, 1)]), Color("e53935"))
	ci.draw_rect(Rect2(15, 10, 6, 2), Color("8d6e63"))


static func _outline(ci: CanvasItem, pts: PackedVector2Array, fill: Color, line: Color = Color("3e2723")) -> void:
	ci.draw_colored_polygon(pts, fill)
	var closed := pts.duplicate()
	closed.append(pts[0])
	ci.draw_polyline(closed, line, 1.5)


static func _house(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-14, -2), Vector2(14, -2), Vector2(14, 16), Vector2(-14, 16)]), Color("fff3e0"))
	_outline(ci, PackedVector2Array([Vector2(-19, 0), Vector2(0, -17), Vector2(19, 0)]), Color("e53935"))
	ci.draw_rect(Rect2(-4, 5, 8, 11), Color("8d6e63"))
	ci.draw_rect(Rect2(-12, 3, 6, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(6, 3, 6, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(8, -15, 4, 9), Color("6d4c41"))


static func _business(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-16, -6), Vector2(16, -6), Vector2(16, 16), Vector2(-16, 16)]), Color("ffe0b2"))
	ci.draw_rect(Rect2(-13, 2, 12, 10), Color("81d4fa"))
	ci.draw_rect(Rect2(3, 2, 9, 14), Color("6d4c41"))
	for i in 5:
		var x := -18.0 + i * 7.2
		var col := Color("1e88e5") if i % 2 == 0 else Color.WHITE
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x, -14), Vector2(x + 7.2, -14), Vector2(x + 7.2, -5), Vector2(x + 3.6, -2), Vector2(x, -5)]), col)
	ci.draw_rect(Rect2(-12, -19, 24, 5), Color("ffb300"))


static func _decoration(ci: CanvasItem) -> void:
	ci.draw_rect(Rect2(-6, 2, 5, 14), Color("6d4c41"))
	ci.draw_circle(Vector2(-4, -6), 11.0, Color("43a047"))
	ci.draw_circle(Vector2(-9, -1), 6.0, Color("66bb6a"))
	ci.draw_circle(Vector2(1, -11), 6.0, Color("66bb6a"))
	var flower := Vector2(11, 9)
	ci.draw_line(flower, flower + Vector2(0, 8), Color("2e7d32"), 2.0)
	for i in 5:
		var a := i * TAU / 5.0
		ci.draw_circle(flower + Vector2(cos(a), sin(a)) * 4.0, 3.0, Color("ec407a"))
	ci.draw_circle(flower, 2.5, Color("ffeb3b"))


static func _farm(ci: CanvasItem) -> void:
	ci.draw_circle(Vector2(-7, -5), 7.0, Color("7cb342"))
	ci.draw_circle(Vector2(5, -7), 6.0, Color("e53935"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(9, -2), Vector2(18, -10), Vector2(14, 0)]), Color("fb8c00"))
	_outline(ci, PackedVector2Array([Vector2(-17, -1), Vector2(17, -1), Vector2(13, 16), Vector2(-13, 16)]), Color("c68642"))
	for y in [4.0, 10.0]:
		ci.draw_line(Vector2(-15, y), Vector2(15, y), Color("8a5525"), 1.2)


static func _boat(ci: CanvasItem) -> void:
	ci.draw_rect(Rect2(-4, -12, 12, 10), Color("eceff1"))
	ci.draw_rect(Rect2(-1, -9, 6, 4), Color("4fc3f7"))
	ci.draw_rect(Rect2(-12, -18, 3, 16), Color("5d4037"))
	_outline(ci, PackedVector2Array([Vector2(-19, -2), Vector2(19, -2), Vector2(13, 10), Vector2(-14, 10)]), Color("2e7d32"))
	ci.draw_line(Vector2(-18, 1), Vector2(18, 1), Color("c62828"), 2.5)
	for i in 3:
		ci.draw_arc(Vector2(-12 + i * 12, 15), 6.0, PI, TAU, 8, Color("29b6f6"), 2.0)


static func _public(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-18, -6), Vector2(0, -18), Vector2(18, -6)]), Color("cfd8dc"))
	ci.draw_rect(Rect2(-17, -6, 34, 4), Color("b0bec5"))
	for x in [-14.0, -6.0, 2.0, 10.0]:
		ci.draw_rect(Rect2(x, -2, 4, 14), Color("eceff1"))
	ci.draw_rect(Rect2(-19, 12, 38, 5), Color("90a4ae"))
	ci.draw_circle(Vector2(0, -10), 3.0, Color("ffca28"))


static func _plot(ci: CanvasItem) -> void:
	var pts := PackedVector2Array([Vector2(0, -12), Vector2(22, 0), Vector2(0, 12), Vector2(-22, 0)])
	_outline(ci, pts, Color("8d6e63"), Color("4e342e"))
	for i in 3:
		var t := (i + 1) / 4.0
		ci.draw_line(Vector2(-22, 0).lerp(Vector2(0, -12), t), Vector2(0, 12).lerp(Vector2(22, 0), t), Color("5d4037"), 1.5)


static func _buoy(ci: CanvasItem) -> void:
	var water := PackedVector2Array([Vector2(0, -10), Vector2(22, 2), Vector2(0, 14), Vector2(-22, 2)])
	ci.draw_colored_polygon(water, Color("4fc3f7"))
	ci.draw_arc(Vector2(0, 6), 9.0, 0, TAU, 16, Color("b3e5fc"), 1.5)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-6, 4), Vector2(6, 4), Vector2(3, -10), Vector2(-3, -10)]), Color("e53935"))
	ci.draw_rect(Rect2(-5, -4, 10, 3), Color.WHITE)
	ci.draw_line(Vector2(0, -10), Vector2(0, -17), Color("37474f"), 2.0)
	ci.draw_circle(Vector2(0, -17), 2.5, Color("ffeb3b"))


static func _unknown(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-14, -12), Vector2(14, -12), Vector2(14, 14), Vector2(-14, 14)]), Color("d7ccc8"))
	ci.draw_line(Vector2(-14, -12), Vector2(14, 14), Color("a1887f"), 1.5)
	ci.draw_line(Vector2(14, -12), Vector2(-14, 14), Color("a1887f"), 1.5)


static func _storefront(ci: CanvasItem, wall: Color, roof: Color, awning_a: Color, awning_b: Color) -> void:
	# Base comum das lojas: fachada, telhado reto, toldo listrado, vitrine e porta.
	_outline(ci, PackedVector2Array([Vector2(-16, -8), Vector2(14, -8), Vector2(14, 15), Vector2(-16, 15)]), wall)
	ci.draw_rect(Rect2(-17, -12, 32, 4), roof)
	for i in 5:
		var x := -17.0 + i * 6.4
		var col := awning_a if i % 2 == 0 else awning_b
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x, -8), Vector2(x + 6.4, -8), Vector2(x + 6.4, -1), Vector2(x + 3.2, 1), Vector2(x, -1)]), col)
	ci.draw_rect(Rect2(-13, 2, 12, 9), Color("e1f5fe"))
	ci.draw_rect(Rect2(-13, 2, 12, 9), Color("37474f"), false, 1.0)
	ci.draw_rect(Rect2(4, 3, 7, 12), Color("4e342e"))


static func _snack_bar(ci: CanvasItem) -> void:
	# Lanchonete: fachada vermelha com toldo vermelho e branco e um hambúrguer gigante no telhado.
	_storefront(ci, Color("ef5350"), Color("b71c1c"), Color("e53935"), Color("fafafa"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-8, -18), Vector2(-6, -24), Vector2(6, -24), Vector2(8, -18)]), Color("ffb74d"))
	ci.draw_rect(Rect2(-9, -18, 18, 2), Color("66bb6a"))
	ci.draw_rect(Rect2(-9, -16, 18, 2), Color("6d4c41"))
	ci.draw_rect(Rect2(-8, -14, 16, 2), Color("ffb74d"))


static func _greengrocer(ci: CanvasItem) -> void:
	# Hortifrúti: toldo verde e amarelo e caixas de frutas na frente.
	_storefront(ci, Color("fff3e0"), Color("33691e"), Color("43a047"), Color("fdd835"))
	ci.draw_rect(Rect2(-18, 9, 16, 6), Color("8d6e63"))
	for p in [Vector2(-15, 8), Vector2(-11, 8), Vector2(-7, 8), Vector2(-4, 8)]:
		ci.draw_circle(p, 2.2, Color("e53935") if int(p.x) % 2 == 0 else Color("ffa000"))
	ci.draw_circle(Vector2(0, -17), 5.0, Color("43a047"))
	ci.draw_circle(Vector2(-1, -18), 3.0, Color("e53935"))


static func _bakery(ci: CanvasItem) -> void:
	# Padaria: fachada creme, toldo marrom e um pão na placa.
	_storefront(ci, Color("ffe0b2"), Color("6d4c41"), Color("8d6e63"), Color("fff8e1"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-9, -16), Vector2(-5, -21), Vector2(5, -21), Vector2(9, -16), Vector2(5, -14), Vector2(-5, -14)]), Color("d7a35a"))
	for x in [-4.0, 0.0, 4.0]:
		ci.draw_line(Vector2(x - 1, -20), Vector2(x + 1, -15), Color("a1662f"), 1.2)


static func _sports_store(ci: CanvasItem) -> void:
	# Loja de esportes: vidro verde-água com uma bola de futebol no telhado.
	_storefront(ci, Color("80cbc4"), Color("00695c"), Color("00897b"), Color("e0f2f1"))
	ci.draw_circle(Vector2(4, -18), 6.0, Color("fafafa"))
	ci.draw_arc(Vector2(4, -18), 6.0, 0, TAU, 16, Color("212121"), 1.2)
	ci.draw_circle(Vector2(4, -18), 2.0, Color("212121"))
	ci.draw_line(Vector2(-12, -12), Vector2(-12, -24), Color("eceff1"), 1.5)
	ci.draw_line(Vector2(-12, -24), Vector2(-4, -24), Color("eceff1"), 1.5)


static func _ice_cream_shop(ci: CanvasItem) -> void:
	# Sorveteria: rosa e branco com uma casquinha gigante na frente.
	_storefront(ci, Color("f8bbd0"), Color("ad1457"), Color("ec407a"), Color("fafafa"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-4, -16), Vector2(4, -16), Vector2(0, -6)]), Color("ffcc80"))
	ci.draw_circle(Vector2(0, -19), 4.5, Color("f48fb1"))
	ci.draw_circle(Vector2(0, -24), 3.0, Color("fff59d"))


static func _chocolate_shop(ci: CanvasItem) -> void:
	# Loja de chocolate a granel (Natal): marrom com toldo vermelho e branco e neve no telhado.
	_storefront(ci, Color("795548"), Color("3e2723"), Color("c62828"), Color("fafafa"))
	ci.draw_rect(Rect2(-17, -14, 32, 3), Color("fafafa"))
	ci.draw_rect(Rect2(-6, -22, 12, 7), Color("4e342e"))
	for x in [-4.0, 0.0, 4.0]:
		ci.draw_line(Vector2(x, -22), Vector2(x, -15), Color("6d4c41"), 1.0)
	ci.draw_circle(Vector2(-14, -16), 2.0, Color("43a047"))


static func _shoe_store(ci: CanvasItem) -> void:
	# Loja de sapatos: lilás com um sapato de salto na placa.
	_storefront(ci, Color("e1bee7"), Color("4a148c"), Color("8e24aa"), Color("f3e5f5"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-8, -16), Vector2(-6, -22), Vector2(0, -19), Vector2(8, -17), Vector2(8, -15), Vector2(-8, -15)]), Color("d81b60"))
	ci.draw_line(Vector2(-7, -15), Vector2(-7, -12), Color("d81b60"), 1.5)


static func _pet_shop(ci: CanvasItem) -> void:
	# Pet shop: rosa e lilás com ossos gigantes no telhado.
	_storefront(ci, Color("f48fb1"), Color("6a1b9a"), Color("ba68c8"), Color("fce4ec"))
	for y in [-17.0, -23.0]:
		ci.draw_rect(Rect2(-6, y - 1.5, 12, 3), Color("eceff1"))
		for x in [-7.0, 7.0]:
			ci.draw_circle(Vector2(x, y - 1.5), 2.0, Color("eceff1"))
			ci.draw_circle(Vector2(x, y + 1.5), 2.0, Color("eceff1"))


static func _sushi_bar(ci: CanvasItem) -> void:
	# Restaurante de sushi: telhado oriental vermelho com pontas curvas e lanternas.
	_outline(ci, PackedVector2Array([Vector2(-14, -6), Vector2(12, -6), Vector2(12, 15), Vector2(-14, 15)]), Color("37474f"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-20, -8), Vector2(-14, -18), Vector2(12, -18), Vector2(18, -8), Vector2(12, -10), Vector2(-14, -10)]), Color("c62828"))
	for i in 4:
		ci.draw_line(Vector2(-12 + i * 7, -17), Vector2(-14 + i * 7, -10), Color("212121"), 1.0)
	ci.draw_rect(Rect2(-11, 0, 10, 8), Color("ffecb3"))
	ci.draw_rect(Rect2(3, 2, 6, 13), Color("212121"))
	for x in [-16.0, 14.0]:
		ci.draw_circle(Vector2(x, -4), 2.5, Color("ff7043"))


static func _juice_bar(ci: CanvasItem) -> void:
	# Bar de sucos: quiosque de madeira com telhado de palha e um copo gigante de suco.
	_outline(ci, PackedVector2Array([Vector2(-14, -4), Vector2(12, -4), Vector2(12, 15), Vector2(-14, 15)]), Color("4fc3f7"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-18, -4), Vector2(-10, -14), Vector2(8, -14), Vector2(16, -4)]), Color("a1887f"))
	ci.draw_rect(Rect2(-14, 4, 26, 3), Color("6d4c41"))
	for x in [-10.0, -3.0, 4.0]:
		ci.draw_circle(Vector2(x, 12), 2.0, Color("e53935"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-4, -26), Vector2(4, -26), Vector2(3, -14), Vector2(-3, -14)]), Color("ffb300"))
	ci.draw_line(Vector2(2, -26), Vector2(5, -31), Color("e53935"), 1.5)


static func _cocktail_bar(ci: CanvasItem) -> void:
	# Bar de coquetel: fachada escura com neon roxo e uma taça na placa.
	_storefront(ci, Color("4527a0"), Color("1a237e"), Color("7e57c2"), Color("b39ddb"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-6, -24), Vector2(6, -24), Vector2(0, -18)]), Color("f48fb1"))
	ci.draw_line(Vector2(0, -18), Vector2(0, -14), Color("eceff1"), 1.5)
	ci.draw_line(Vector2(-3, -14), Vector2(3, -14), Color("eceff1"), 1.5)
	ci.draw_circle(Vector2(4, -23), 1.5, Color("aed581"))


static func _pool_hall(ci: CanvasItem) -> void:
	# Salão de sinuca: prédio verde de feltro com uma bola 8 gigante.
	_storefront(ci, Color("2e7d32"), Color("5d4037"), Color("388e3c"), Color("c8e6c9"))
	ci.draw_circle(Vector2(0, -19), 7.0, Color("212121"))
	ci.draw_circle(Vector2(-1, -20), 3.0, Color("fafafa"))
	ci.draw_line(Vector2(-14, -16), Vector2(14, -26), Color("d7a35a"), 1.5)


static func _jewelry_store(ci: CanvasItem) -> void:
	# Joalheria: prédio de mármore escuro com um anel de diamante na entrada.
	_outline(ci, PackedVector2Array([Vector2(-14, -10), Vector2(12, -10), Vector2(12, 15), Vector2(-14, 15)]), Color("455a64"))
	for x in [-14.0, 8.0]:
		ci.draw_rect(Rect2(x, -10, 4, 25), Color("cfd8dc"))
	ci.draw_rect(Rect2(-8, 2, 14, 13), Color("263238"))
	ci.draw_arc(Vector2(-1, -16), 6.0, 0, TAU, 16, Color("fbc02d"), 2.0)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-5, -24), Vector2(3, -24), Vector2(5, -21), Vector2(-1, -16), Vector2(-7, -21)]), Color("b3e5fc"))


static func _flip_flop_store(ci: CanvasItem) -> void:
	# Loja de chinelos: prédio de vidro cujo telhado é um chinelo azul gigante.
	_outline(ci, PackedVector2Array([Vector2(-14, -6), Vector2(12, -6), Vector2(12, 15), Vector2(-14, 15)]), Color("b3e5fc"))
	ci.draw_rect(Rect2(-11, 0, 18, 8), Color("e1f5fe"))
	ci.draw_rect(Rect2(3, 4, 6, 11), Color("0277bd"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-18, -6), Vector2(-16, -14), Vector2(-4, -18), Vector2(12, -16), Vector2(18, -10), Vector2(16, -6)]), Color("1e88e5"))
	ci.draw_line(Vector2(-2, -16), Vector2(-8, -10), Color("fafafa"), 2.0)
	ci.draw_line(Vector2(-2, -16), Vector2(4, -10), Color("fafafa"), 2.0)


static func _cinema(ci: CanvasItem) -> void:
	# Cinema: fachada vermelha com letreiro luminoso, marquise e tapete vermelho.
	_outline(ci, PackedVector2Array([Vector2(-16, -14), Vector2(14, -14), Vector2(14, 15), Vector2(-16, 15)]), Color("e53935"))
	ci.draw_rect(Rect2(-12, -26, 22, 10), Color("fff59d"))
	ci.draw_rect(Rect2(-12, -26, 22, 10), Color("212121"), false, 1.0)
	for i in 6:
		ci.draw_circle(Vector2(-10 + i * 3.6, -21), 1.0, Color("ff7043"))
	ci.draw_rect(Rect2(-18, -2, 34, 4), Color("ffd54f"))
	ci.draw_rect(Rect2(-6, 4, 10, 11), Color("4e342e"))
	ci.draw_rect(Rect2(-4, 15, 6, 3), Color("b71c1c"))
	for x in [-13.0, 8.0]:
		ci.draw_rect(Rect2(x, 5, 4, 7), Color("fff8e1"))


static func _ground(ci: CanvasItem, half_w: float, half_h: float, col: Color) -> void:
	# Losango de chão usado como base das decorações.
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -half_h), Vector2(half_w, 0), Vector2(0, half_h), Vector2(-half_w, 0)]), col)


static func _sidewalk(ci: CanvasItem) -> void:
	# Calçada: losango creme dividido em 4 ladrilhos.
	_ground(ci, 20, 10, Color("e6dcc3"))
	ci.draw_line(Vector2(-10, -5), Vector2(10, 5), Color("b9ab8c"), 1.2)
	ci.draw_line(Vector2(10, -5), Vector2(-10, 5), Color("b9ab8c"), 1.2)


static func _trail(ci: CanvasItem) -> void:
	# Trilha: tábuas de madeira sobre a grama.
	_ground(ci, 20, 10, Color("8bc34a"))
	for i in 3:
		var o := -6.0 + i * 6.0
		ci.draw_line(Vector2(-8 + o, -4 + o * 0.5 + 4), Vector2(4 + o, 2 + o * 0.5 + 4), Color("6d4c41"), 3.0)


static func _candy_stall(ci: CanvasItem) -> void:
	# Barraca de doces: balcão rosa com toldo e doces redondos em cima.
	_outline(ci, PackedVector2Array([Vector2(-16, -2), Vector2(16, -2), Vector2(16, 12), Vector2(-16, 12)]), Color("f48fb1"))
	ci.draw_rect(Rect2(-16, 4, 32, 3), Color("fafafa"))
	for i in 4:
		var x := -12.0 + i * 8.0
		ci.draw_circle(Vector2(x, -6), 4.0, Color("8d6e63"))
		ci.draw_circle(Vector2(x, -8), 2.0, Color("fff8e1"))


static func _cherry_park(ci: CanvasItem) -> void:
	# Parque da cerejeira: gramado com uma cerejeira rosa, banquinho e flores.
	_ground(ci, 22, 11, Color("7cb342"))
	ci.draw_rect(Rect2(-2, -10, 4, 14), Color("5d4037"))
	for p in [Vector2(-8, -14), Vector2(8, -14), Vector2(0, -20), Vector2(-4, -10), Vector2(5, -9)]:
		ci.draw_circle(p, 6.0, Color("f06292"))
	ci.draw_circle(Vector2(0, -15), 5.0, Color("f8bbd0"))
	ci.draw_rect(Rect2(8, 4, 8, 2), Color("8d6e63"))
	for p in [Vector2(-14, 2), Vector2(-10, 5), Vector2(12, -2)]:
		ci.draw_circle(p, 1.6, Color("e53935"))


static func _topiary_base(ci: CanvasItem) -> void:
	# Canteiro redondo com borda vermelha e flores, base das esculturas de arbusto.
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, 0), Vector2(18, 7), Vector2(0, 14), Vector2(-18, 7)]), Color("c62828"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, 2), Vector2(14, 7), Vector2(0, 12), Vector2(-14, 7)]), Color("ef9a9a"))
	for p in [Vector2(-12, 7), Vector2(12, 7), Vector2(0, 12)]:
		ci.draw_circle(p, 1.5, Color("fdd835"))


static func _chicken_topiary(ci: CanvasItem) -> void:
	# Escultura de galinha feita de arbusto, sobre canteiro.
	_topiary_base(ci)
	ci.draw_circle(Vector2(0, -2), 9.0, Color("388e3c"))
	ci.draw_circle(Vector2(-8, -12), 5.0, Color("388e3c"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(6, -6), Vector2(14, -16), Vector2(11, -2)]), Color("2e7d32"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-13, -12), Vector2(-17, -10), Vector2(-13, -9)]), Color("fbc02d"))


static func _rabbit_topiary(ci: CanvasItem) -> void:
	# Escultura de coelho feita de arbusto, sobre canteiro.
	_topiary_base(ci)
	ci.draw_circle(Vector2(2, -2), 9.0, Color("388e3c"))
	ci.draw_circle(Vector2(-8, -9), 5.0, Color("388e3c"))
	for x in [-10.0, -6.0]:
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x - 1.5, -12), Vector2(x, -22), Vector2(x + 1.5, -12)]), Color("2e7d32"))
	ci.draw_circle(Vector2(11, 0), 3.0, Color("66bb6a"))


static func _white_fence(ci: CanvasItem) -> void:
	# Cerca branca de ripas.
	for i in 4:
		var x := -12.0 + i * 8.0
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x - 2, 10), Vector2(x - 2, -4), Vector2(x, -7), Vector2(x + 2, -4), Vector2(x + 2, 10)]), Color("fafafa"))
	ci.draw_rect(Rect2(-15, -1, 30, 2), Color("eeeeee"))
	ci.draw_rect(Rect2(-15, 5, 30, 2), Color("eeeeee"))


static func _hedge(ci: CanvasItem) -> void:
	# Cerca viva: bloco de arbusto aparado.
	_outline(ci, PackedVector2Array([Vector2(-14, -6), Vector2(14, -6), Vector2(14, 10), Vector2(-14, 10)]), Color("43a047"))
	for p in [Vector2(-8, -6), Vector2(0, -7), Vector2(8, -6)]:
		ci.draw_circle(p, 4.0, Color("4caf50"))


static func _pot(ci: CanvasItem) -> void:
	# Vaso de barro usado pelos vasos de planta e de flores.
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-8, 0), Vector2(8, 0), Vector2(6, 12), Vector2(-6, 12)]), Color("bf6f4a"))
	ci.draw_rect(Rect2(-9, -2, 18, 3), Color("a1574a"))


static func _plant_pot(ci: CanvasItem) -> void:
	# Vaso de planta: folhagem verde alta.
	_pot(ci)
	for a in [-0.6, -0.2, 0.2, 0.6]:
		ci.draw_line(Vector2(0, -2), Vector2(sin(a) * 14, -2 - cos(a) * 16), Color("2e7d32"), 3.0)


static func _flower_pot(ci: CanvasItem) -> void:
	# Vaso com flores coloridas.
	_pot(ci)
	ci.draw_circle(Vector2(0, -6), 7.0, Color("66bb6a"))
	for p in [Vector2(-5, -8), Vector2(4, -10), Vector2(0, -3), Vector2(5, -4), Vector2(-4, -2)]:
		ci.draw_circle(p, 2.2, Color("e91e63") if int(p.x) % 2 == 0 else Color("fdd835"))


static func _sun_lounger(ci: CanvasItem) -> void:
	# Cadeira de sol listrada.
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-14, 4), Vector2(6, 4), Vector2(14, -8), Vector2(10, -10), Vector2(4, 0), Vector2(-14, 0)]), Color("29b6f6"))
	ci.draw_line(Vector2(-6, 0), Vector2(-6, 4), Color("fafafa"), 2.0)
	ci.draw_line(Vector2(2, 0), Vector2(2, 4), Color("fafafa"), 2.0)
	for x in [-12.0, 4.0]:
		ci.draw_line(Vector2(x, 4), Vector2(x, 10), Color("8d6e63"), 1.5)


static func _flagpole(ci: CanvasItem) -> void:
	# Mastro com a bandeira da cidade.
	ci.draw_rect(Rect2(-5, 10, 10, 3), Color("9e9e9e"))
	ci.draw_line(Vector2(0, 10), Vector2(0, -22), Color("cfd8dc"), 2.0)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(1, -22), Vector2(16, -19), Vector2(14, -14), Vector2(1, -12)]), Color("1e88e5"))
	ci.draw_circle(Vector2(8, -17), 2.5, Color("fdd835"))


static func _beach_umbrella(ci: CanvasItem) -> void:
	# Guarda-sol listrado.
	ci.draw_line(Vector2(0, -10), Vector2(0, 12), Color("8d6e63"), 1.5)
	for i in 4:
		var x := -16.0 + i * 8.0
		ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -16), Vector2(x, -6), Vector2(x + 8, -6)]), Color("e53935") if i % 2 == 0 else Color("fafafa"))


static func _bench(ci: CanvasItem) -> void:
	# Banco de praça de madeira com pés de ferro.
	ci.draw_rect(Rect2(-14, -8, 28, 3), Color("8d6e63"))
	ci.draw_rect(Rect2(-14, -3, 28, 3), Color("8d6e63"))
	ci.draw_rect(Rect2(-15, 2, 30, 3), Color("a1887f"))
	for x in [-12.0, 10.0]:
		ci.draw_rect(Rect2(x, 2, 2, 9), Color("37474f"))


static func _phone_booth(ci: CanvasItem) -> void:
	# Orelhão: concha laranja num poste.
	ci.draw_line(Vector2(0, -4), Vector2(0, 12), Color("607d8b"), 2.0)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-9, 0), Vector2(-10, -12), Vector2(-4, -20), Vector2(4, -20), Vector2(10, -12), Vector2(9, 0)]), Color("ff8f00"))
	ci.draw_rect(Rect2(-3, -10, 6, 7), Color("455a64"))


static func _tree(ci: CanvasItem) -> void:
	# Árvore redonda.
	ci.draw_rect(Rect2(-2, -2, 4, 14), Color("6d4c41"))
	ci.draw_circle(Vector2(0, -10), 10.0, Color("388e3c"))
	ci.draw_circle(Vector2(-3, -13), 5.0, Color("4caf50"))


static func _well(ci: CanvasItem) -> void:
	# Poço de pedra com telhadinho.
	_outline(ci, PackedVector2Array([Vector2(-10, 0), Vector2(10, 0), Vector2(10, 12), Vector2(-10, 12)]), Color("9e9e9e"))
	for x in [-9.0, 7.0]:
		ci.draw_rect(Rect2(x, -14, 2, 14), Color("6d4c41"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-14, -12), Vector2(0, -22), Vector2(14, -12)]), Color("c62828"))
	ci.draw_line(Vector2(0, -12), Vector2(0, -2), Color("5d4037"), 1.0)
	ci.draw_rect(Rect2(-2, -4, 4, 4), Color("8d6e63"))


static func _wood_gate(ci: CanvasItem) -> void:
	# Portão de cerca de madeira.
	for x in [-14.0, 11.0]:
		ci.draw_rect(Rect2(x, -12, 3, 24), Color("5d4037"))
	for y in [-6.0, 4.0]:
		ci.draw_rect(Rect2(-11, y, 22, 3), Color("a1887f"))
	ci.draw_line(Vector2(-11, 7), Vector2(11, -6), Color("a1887f"), 2.5)


static func _bus_stop(ci: CanvasItem) -> void:
	# Ponto de ônibus: abrigo de vidro com teto e banco.
	ci.draw_rect(Rect2(-16, -14, 32, 3), Color("1565c0"))
	ci.draw_rect(Rect2(-14, -11, 28, 18), Color(0.7, 0.9, 1.0, 0.6))
	for x in [-15.0, 13.0]:
		ci.draw_rect(Rect2(x, -11, 2, 22), Color("607d8b"))
	ci.draw_rect(Rect2(-10, 3, 20, 3), Color("8d6e63"))
	ci.draw_circle(Vector2(18, -16), 3.0, Color("fdd835"))
	ci.draw_line(Vector2(18, -13), Vector2(18, 11), Color("607d8b"), 1.2)


static func _rock(ci: CanvasItem) -> void:
	# Pedra cinza.
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-12, 8), Vector2(-10, -2), Vector2(-3, -8), Vector2(7, -6), Vector2(12, 2), Vector2(9, 9)]), Color("90a4ae"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-8, -1), Vector2(-3, -6), Vector2(4, -5), Vector2(-2, 0)]), Color("b0bec5"))


static func _coconut_cart(ci: CanvasItem) -> void:
	# Carrinho de água de coco: carrinho com rodas, guarda-sol e cocos verdes.
	_outline(ci, PackedVector2Array([Vector2(-13, -2), Vector2(11, -2), Vector2(11, 8), Vector2(-13, 8)]), Color("4fc3f7"))
	for x in [-9.0, 7.0]:
		ci.draw_circle(Vector2(x, 10), 3.0, Color("37474f"))
	for x in [-8.0, -2.0, 4.0]:
		ci.draw_circle(Vector2(x, -5), 3.0, Color("7cb342"))
	ci.draw_line(Vector2(8, -2), Vector2(8, -18), Color("8d6e63"), 1.2)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-2, -14), Vector2(8, -22), Vector2(18, -14)]), Color("fdd835"))


static func _square_fountain(ci: CanvasItem) -> void:
	# Fonte de praça: bacia redonda de pedra com jato de água.
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -2), Vector2(18, 6), Vector2(0, 14), Vector2(-18, 6)]), Color("b0bec5"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, 1), Vector2(13, 6), Vector2(0, 11), Vector2(-13, 6)]), Color("4fc3f7"))
	ci.draw_rect(Rect2(-2, -8, 4, 12), Color("b0bec5"))
	for a in [-0.8, 0.0, 0.8]:
		ci.draw_line(Vector2(0, -10), Vector2(sin(a) * 9, -16 + absf(a) * 8), Color("b3e5fc"), 2.0)


static func _rocks_palms(ci: CanvasItem) -> void:
	# Pedras e coqueiros: duas palmeiras sobre pedras e areia.
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-20, 6), Vector2(-8, 0), Vector2(20, 2), Vector2(8, 10)]), Color("ffe082"))
	for p in [Vector2(-12, 4), Vector2(2, 6), Vector2(12, 2)]:
		ci.draw_circle(p, 4.0, Color("90a4ae"))
	for base in [Vector2(-6, 2), Vector2(8, 0)]:
		ci.draw_line(base, base + Vector2(2, -20), Color("8d6e63"), 2.0)
		for a in [-1.2, -0.4, 0.4, 1.2]:
			ci.draw_line(base + Vector2(2, -20), base + Vector2(2 + sin(a) * 10, -20 + cos(a) * 4), Color("43a047"), 2.0)


static func _fountain_lake(ci: CanvasItem) -> void:
	# Lago com fonte no meio, cercado de grama.
	_ground(ci, 22, 11, Color("7cb342"))
	_ground(ci, 16, 8, Color("29b6f6"))
	ci.draw_rect(Rect2(-1.5, -10, 3, 8), Color("b0bec5"))
	for a in [-0.7, 0.0, 0.7]:
		ci.draw_line(Vector2(0, -11), Vector2(sin(a) * 8, -16 + absf(a) * 6), Color("e1f5fe"), 2.0)
	ci.draw_circle(Vector2(-14, -2), 3.0, Color("388e3c"))


static func _tree_plaza(ci: CanvasItem) -> void:
	# Praça arborizada: calçada no centro e uma árvore em cada quina.
	_ground(ci, 22, 11, Color("7cb342"))
	_ground(ci, 12, 6, Color("e6dcc3"))
	for p in [Vector2(0, -9), Vector2(17, 0), Vector2(0, 9), Vector2(-17, 0)]:
		ci.draw_line(p, p + Vector2(0, -6), Color("6d4c41"), 1.5)
		ci.draw_circle(p + Vector2(0, -9), 5.0, Color("388e3c"))


# --- Agricultura: sementes (a planta pronta sobre um monte de terra) ---

static func _mound(ci: CanvasItem) -> void:
	# Montinho de terra arada embaixo de cada planta.
	_ground(ci, 20, 9, Color("8d6e63"))
	for x in [-8.0, 0.0, 8.0]:
		ci.draw_line(Vector2(x - 6, 3 - x * 0.2), Vector2(x + 6, -3 - x * 0.2), Color("5d4037"), 1.2)

static func _leaves(ci: CanvasItem, at: Vector2, col: Color = Color("43a047")) -> void:
	ci.draw_colored_polygon(PackedVector2Array([at, at + Vector2(-7, -5), at + Vector2(-2, -1)]), col)
	ci.draw_colored_polygon(PackedVector2Array([at, at + Vector2(7, -5), at + Vector2(2, -1)]), col)

static func _tomato(ci: CanvasItem) -> void:
	_mound(ci)
	ci.draw_line(Vector2(0, 4), Vector2(0, -16), Color("2e7d32"), 2.0)
	_leaves(ci, Vector2(0, -6))
	for p in [Vector2(-6, -4), Vector2(6, -10), Vector2(-3, -15)]:
		ci.draw_circle(p, 4.5, Color("e53935"))
		ci.draw_circle(p + Vector2(-1.5, -1.5), 1.2, Color("ffcdd2"))

static func _melon(ci: CanvasItem) -> void:
	_mound(ci)
	_leaves(ci, Vector2(-6, -2))
	ci.draw_circle(Vector2(3, -6), 9.0, Color("cddc39"))
	for a in [-0.6, 0.0, 0.6]:
		ci.draw_line(Vector2(3, -15), Vector2(3 + a * 12, 2), Color("9e9d24"), 1.0)

static func _pineapple(ci: CanvasItem) -> void:
	_mound(ci)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -16), Vector2(-6, -26), Vector2(-1, -20), Vector2(0, -28), Vector2(1, -20), Vector2(6, -26)]), Color("43a047"))
	_outline(ci, PackedVector2Array([Vector2(-7, -15), Vector2(7, -15), Vector2(8, -6), Vector2(5, 2), Vector2(-5, 2), Vector2(-8, -6)]), Color("ffb300"), Color("8d5a00"))
	for i in 3:
		ci.draw_line(Vector2(-7, -12 + i * 5), Vector2(7, -9 + i * 5), Color("a76b00"), 1.0)

static func _potato(ci: CanvasItem) -> void:
	_mound(ci)
	_leaves(ci, Vector2(0, -12))
	ci.draw_line(Vector2(0, -2), Vector2(0, -12), Color("2e7d32"), 2.0)
	for p in [Vector2(-7, 0), Vector2(6, -2), Vector2(0, 3)]:
		ci.draw_circle(p, 5.0, Color("c8a165"))
		ci.draw_circle(p + Vector2(1, -1), 0.9, Color("7a5a2b"))

static func _cocoa(ci: CanvasItem) -> void:
	_mound(ci)
	ci.draw_rect(Rect2(-2, -18, 4, 22), Color("6d4c41"))
	ci.draw_circle(Vector2(0, -20), 9.0, Color("388e3c"))
	for p in [Vector2(-5, -6), Vector2(5, -9)]:
		_outline(ci, PackedVector2Array([p + Vector2(0, -6), p + Vector2(3, -1), p + Vector2(0, 5), p + Vector2(-3, -1)]), Color("e65100"), Color("6d2a00"))

static func _soy(ci: CanvasItem) -> void:
	_mound(ci)
	for x in [-7.0, 0.0, 7.0]:
		ci.draw_line(Vector2(x, 2), Vector2(x, -14), Color("689f38"), 1.5)
		_leaves(ci, Vector2(x, -10), Color("7cb342"))
		ci.draw_rect(Rect2(x + 1, -8, 3, 7), Color("c0ca33"))

static func _corn(ci: CanvasItem) -> void:
	_mound(ci)
	for x in [-6.0, 6.0]:
		ci.draw_line(Vector2(x, 2), Vector2(x, -22), Color("558b2f"), 2.0)
		_leaves(ci, Vector2(x, -8), Color("7cb342"))
		_outline(ci, PackedVector2Array([Vector2(x + 1, -20), Vector2(x + 5, -16), Vector2(x + 4, -6), Vector2(x + 1, -8)]), Color("fdd835"), Color("a58a00"))

static func _carrot(ci: CanvasItem) -> void:
	_mound(ci)
	for x in [-7.0, 5.0]:
		_outline(ci, PackedVector2Array([Vector2(x - 4, -6), Vector2(x + 4, -6), Vector2(x, 6)]), Color("fb8c00"), Color("a54f00"))
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x, -6), Vector2(x - 5, -16), Vector2(x, -10), Vector2(x + 5, -16)]), Color("43a047"))

static func _pepper(ci: CanvasItem) -> void:
	# Pé de pimenta com pimentas vermelhas compridas penduradas.
	_mound(ci)
	ci.draw_line(Vector2(0, 4), Vector2(0, -14), Color("2e7d32"), 2.0)
	ci.draw_circle(Vector2(0, -14), 7.0, Color("388e3c"))
	_leaves(ci, Vector2(0, -6))
	for p in [Vector2(-6, -10), Vector2(4, -12), Vector2(7, -6), Vector2(-3, -5)]:
		_outline(ci, PackedVector2Array([p + Vector2(-1.5, 0), p + Vector2(1.5, 0), p + Vector2(0.5, 8), p + Vector2(-0.5, 7)]), Color("e53935"), Color("8e1c1c"))

static func _strawberry(ci: CanvasItem) -> void:
	_mound(ci)
	_leaves(ci, Vector2(0, -4))
	for p in [Vector2(-6, -6), Vector2(5, -8)]:
		_outline(ci, PackedVector2Array([p + Vector2(-5, -4), p + Vector2(5, -4), p + Vector2(0, 7)]), Color("e53935"), Color("8e1c1c"))
		ci.draw_colored_polygon(PackedVector2Array([p + Vector2(-4, -4), p + Vector2(0, -8), p + Vector2(4, -4)]), Color("43a047"))

static func _sugar_cane(ci: CanvasItem) -> void:
	_mound(ci)
	for x in [-8.0, -2.0, 4.0, 9.0]:
		ci.draw_line(Vector2(x, 2), Vector2(x + 1, -24), Color("9ccc65"), 2.5)
		for y in [-6.0, -13.0, -20.0]:
			ci.draw_line(Vector2(x - 1.5, y), Vector2(x + 2.5, y), Color("558b2f"), 1.0)

static func _watermelon(ci: CanvasItem) -> void:
	_mound(ci)
	_leaves(ci, Vector2(-9, -3))
	ci.draw_circle(Vector2(2, -6), 10.0, Color("2e7d32"))
	for a in [-4.0, 0.0, 4.0]:
		ci.draw_line(Vector2(2 + a, -15), Vector2(2 + a * 1.4, 3), Color("a5d6a7"), 1.5)

static func _cotton(ci: CanvasItem) -> void:
	_mound(ci)
	for x in [-7.0, 0.0, 7.0]:
		ci.draw_line(Vector2(x, 2), Vector2(x, -12), Color("6d4c41"), 1.5)
		ci.draw_circle(Vector2(x, -14), 4.5, Color.WHITE)
		ci.draw_circle(Vector2(x + 2, -12), 3.0, Color("eeeeee"))

static func _roses(ci: CanvasItem) -> void:
	_mound(ci)
	for p in [Vector2(-7, -10), Vector2(0, -15), Vector2(7, -9)]:
		ci.draw_line(Vector2(p.x, 2), p, Color("2e7d32"), 1.5)
		_leaves(ci, Vector2(p.x, p.y + 7))
		ci.draw_circle(p, 4.5, Color("ec407a"))
		ci.draw_arc(p, 2.2, 0.0, TAU * 0.8, 10, Color("ad1457"), 1.0)

static func _mushrooms(ci: CanvasItem) -> void:
	_mound(ci)
	for m in [[Vector2(-6, -2), 6.0], [Vector2(5, -6), 7.5]]:
		var p: Vector2 = m[0]
		var r: float = m[1]
		ci.draw_rect(Rect2(p.x - r * 0.3, p.y - r * 0.4, r * 0.6, r * 0.9), Color("fff8e1"))
		ci.draw_colored_polygon(PackedVector2Array([p + Vector2(-r, -r * 0.4), p + Vector2(-r * 0.6, -r * 1.1), p + Vector2(0, -r * 1.4), p + Vector2(r * 0.6, -r * 1.1), p + Vector2(r, -r * 0.4)]), Color("8d6e63"))
		ci.draw_circle(p + Vector2(-r * 0.3, -r * 0.9), r * 0.15, Color("efebe9"))

static func _coffee(ci: CanvasItem) -> void:
	_mound(ci)
	ci.draw_circle(Vector2(0, -10), 11.0, Color("2e7d32"))
	ci.draw_circle(Vector2(-4, -13), 6.0, Color("388e3c"))
	for p in [Vector2(-5, -6), Vector2(4, -10), Vector2(1, -3), Vector2(6, -4), Vector2(-2, -14)]:
		ci.draw_circle(p, 2.0, Color("c62828"))

# --- Agricultura: armazéns ---

static func _small_silo(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-7, -10), Vector2(7, -10), Vector2(7, 6), Vector2(-7, 6)]), Color("b0bec5"), Color("455a64"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-8, -10), Vector2(0, -17), Vector2(8, -10)]), Color("78909c"))
	for y in [-5.0, 0.0]:
		ci.draw_line(Vector2(-7, y), Vector2(7, y), Color("78909c"), 1.0)

static func _silo(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-9, -20), Vector2(9, -20), Vector2(9, 8), Vector2(-9, 8)]), Color("cfd8dc"), Color("455a64"))
	ci.draw_circle(Vector2(0, -20), 9.0, Color("90a4ae"))
	for y in [-13.0, -6.0, 1.0]:
		ci.draw_line(Vector2(-9, y), Vector2(9, y), Color("90a4ae"), 1.2)
	ci.draw_line(Vector2(6, -18), Vector2(6, 8), Color("546e7a"), 1.0)

static func _wood_barn(ci: CanvasItem) -> void:
	# Celeiro simples de madeira.
	_outline(ci, PackedVector2Array([Vector2(-16, -4), Vector2(0, -16), Vector2(16, -4), Vector2(16, 16), Vector2(-16, 16)]), Color("a1887f"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-18, -3), Vector2(0, -18), Vector2(18, -3), Vector2(16, -2), Vector2(0, -15), Vector2(-16, -2)]), Color("6d4c41"))
	for x in [-10.0, -4.0, 4.0, 10.0]:
		ci.draw_line(Vector2(x, -2), Vector2(x, 16), Color("8d6e63"), 1.0)
	ci.draw_rect(Rect2(-6, 4, 12, 12), Color("5d4037"))
	ci.draw_line(Vector2(0, 4), Vector2(0, 16), Color("3e2723"), 1.0)

static func _luxury_barn(ci: CanvasItem) -> void:
	# Celeiro de luxo: branco, telhado azul e cata-vento dourado.
	_outline(ci, PackedVector2Array([Vector2(-17, -4), Vector2(-11, -16), Vector2(11, -16), Vector2(17, -4), Vector2(17, 16), Vector2(-17, 16)]), Color("fafafa"), Color("455a64"))
	_outline(ci, PackedVector2Array([Vector2(-19, -3), Vector2(-12, -18), Vector2(12, -18), Vector2(19, -3)]), Color("1e88e5"), Color("0d47a1"))
	ci.draw_rect(Rect2(-8, 3, 16, 13), Color("1565c0"))
	ci.draw_line(Vector2(-8, 3), Vector2(8, 16), Color("ffd54f"), 1.5)
	ci.draw_line(Vector2(8, 3), Vector2(-8, 16), Color("ffd54f"), 1.5)
	ci.draw_line(Vector2(0, -18), Vector2(0, -26), Color("ffb300"), 1.5)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -26), Vector2(7, -24), Vector2(0, -22)]), Color("ffb300"))
	ci.draw_circle(Vector2(0, -11), 3.0, Color("ffd54f"))


# --- Decorações: segunda leva ---

static func _street_market(ci: CanvasItem) -> void:
	# Duas barracas de feira com toldo listrado e caixotes de frutas.
	for x in [-9.0, 9.0]:
		ci.draw_rect(Rect2(x - 8, -2, 16, 10), Color("a1887f"))
		ci.draw_line(Vector2(x - 8, -2), Vector2(x - 8, -14), Color("5d4037"), 1.5)
		ci.draw_line(Vector2(x + 8, -2), Vector2(x + 8, -14), Color("5d4037"), 1.5)
		for i in 4:
			ci.draw_rect(Rect2(x - 9 + i * 4.5, -17, 4.5, 5), Color("e53935") if i % 2 == 0 else Color.WHITE)
	for p in [Vector2(-13, -4), Vector2(-7, -4), Vector2(5, -4), Vector2(11, -4)]:
		ci.draw_circle(p, 2.5, Color("ff9800") if p.x < 0 else Color("7cb342"))

static func _hot_dog_cart(ci: CanvasItem) -> void:
	ci.draw_circle(Vector2(-8, 10), 3.5, Color("37474f"))
	ci.draw_circle(Vector2(8, 10), 3.5, Color("37474f"))
	_outline(ci, PackedVector2Array([Vector2(-12, -4), Vector2(12, -4), Vector2(12, 8), Vector2(-12, 8)]), Color("eceff1"), Color("546e7a"))
	ci.draw_line(Vector2(0, -4), Vector2(0, -18), Color("90a4ae"), 1.5)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-14, -16), Vector2(0, -24), Vector2(14, -16)]), Color("fbc02d"))
	_outline(ci, PackedVector2Array([Vector2(-8, 0), Vector2(8, 0), Vector2(7, 4), Vector2(-7, 4)]), Color("e8a35a"), Color("8d5a2b"))
	ci.draw_line(Vector2(-6, 1.5), Vector2(6, 1.5), Color("c62828"), 2.0)

static func _lifeguard_tower(ci: CanvasItem) -> void:
	for x in [-8.0, 8.0]:
		ci.draw_line(Vector2(x, 12), Vector2(x * 0.6, -6), Color("ffffff"), 2.0)
	ci.draw_line(Vector2(-8, 4), Vector2(8, 4), Color("eeeeee"), 1.5)
	_outline(ci, PackedVector2Array([Vector2(-9, -16), Vector2(9, -16), Vector2(9, -6), Vector2(-9, -6)]), Color("e53935"), Color("8e1c1c"))
	ci.draw_rect(Rect2(-6, -14, 12, 5), Color("fff59d"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-12, -16), Vector2(0, -24), Vector2(12, -16)]), Color("fafafa"))
	ci.draw_line(Vector2(10, -16), Vector2(10, -28), Color("757575"), 1.2)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(10, -28), Vector2(17, -26), Vector2(10, -24)]), Color("e53935"))

static func _araucaria(ci: CanvasItem) -> void:
	# Pinheiro em taça: tronco alto e copa reta em cima.
	ci.draw_rect(Rect2(-1.5, -14, 3, 26), Color("6d4c41"))
	for y in [-14.0, -19.0, -24.0]:
		var w: float = 14.0 - (y + 14.0) * -0.3
		ci.draw_colored_polygon(PackedVector2Array([Vector2(-w, y), Vector2(0, y - 5), Vector2(w, y), Vector2(0, y - 2)]), Color("2e7d32"))

static func _palm_tree(ci: CanvasItem) -> void:
	ci.draw_polyline(PackedVector2Array([Vector2(0, 12), Vector2(2, 0), Vector2(1, -10), Vector2(-1, -20)]), Color("8d6e63"), 3.0)
	for a in [-2.6, -2.0, -1.1, -0.5, 0.2]:
		var tip := Vector2(-1, -20) + Vector2.from_angle(a) * 14.0
		ci.draw_colored_polygon(PackedVector2Array([Vector2(-1, -20), tip + Vector2(0, -2), tip + Vector2(0, 2)]), Color("43a047"))
	ci.draw_circle(Vector2(1, -18), 2.0, Color("6d4c41"))

static func _shrub(ci: CanvasItem) -> void:
	for c in [[Vector2(-6, 2), 7.0], [Vector2(6, 2), 7.0], [Vector2(0, -4), 8.0]]:
		ci.draw_circle(c[0], c[1], Color("388e3c"))
	ci.draw_circle(Vector2(-2, -7), 3.5, Color("4caf50"))

static func _willow(ci: CanvasItem) -> void:
	# Salgueiro-chorão: galhos caindo em volta do tronco.
	ci.draw_rect(Rect2(-2, -6, 4, 18), Color("6d4c41"))
	ci.draw_circle(Vector2(0, -14), 10.0, Color("7cb342"))
	for x in [-11.0, -7.0, -3.0, 3.0, 7.0, 11.0]:
		ci.draw_line(Vector2(x * 0.8, -16), Vector2(x, 6 - absf(x) * 0.5), Color("9ccc65"), 2.0)

static func _flower_bed(ci: CanvasItem) -> void:
	_ground(ci, 22, 11, Color("6d4c41"))
	_ground(ci, 19, 9.5, Color("558b2f"))
	var cols := [Color("e53935"), Color("fdd835"), Color("ec407a"), Color("ab47bc"), Color.WHITE]
	var i := 0
	for y in range(-6, 8, 4):
		for x in range(-16, 18, 5):
			if absf(x) / 19.0 + absf(y) / 9.5 < 0.9:
				ci.draw_circle(Vector2(x, y), 2.2, cols[i % cols.size()])
				i += 1

static func _gazebo(ci: CanvasItem) -> void:
	_ground(ci, 20, 10, Color("e6dcc3"))
	for x in [-14.0, -5.0, 5.0, 14.0]:
		ci.draw_line(Vector2(x, 6 - absf(x) * 0.2), Vector2(x, -12), Color.WHITE, 2.0)
	_outline(ci, PackedVector2Array([Vector2(-18, -12), Vector2(0, -26), Vector2(18, -12), Vector2(0, -8)]), Color("c62828"), Color("7f1d1d"))
	ci.draw_line(Vector2(-14, -2), Vector2(14, -2), Color.WHITE, 1.5)
	ci.draw_circle(Vector2(0, -27), 2.0, Color("ffd54f"))

static func _waterfall_rocks(ci: CanvasItem) -> void:
	_ground(ci, 22, 11, Color("4fc3f7"))
	_outline(ci, PackedVector2Array([Vector2(-18, -4), Vector2(-12, -22), Vector2(0, -26), Vector2(10, -20), Vector2(16, -6), Vector2(4, -2)]), Color("9e9e9e"), Color("424242"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-4, -22), Vector2(2, -22), Vector2(4, 2), Vector2(-6, 2)]), Color("b3e5fc"))
	for x in [-3.0, 0.0]:
		ci.draw_line(Vector2(x, -20), Vector2(x, 0), Color.WHITE, 1.0)
	for p in [Vector2(-14, 4), Vector2(12, 3), Vector2(6, 7)]:
		ci.draw_circle(p, 3.5, Color("757575"))
	ci.draw_circle(Vector2(-12, -18), 4.0, Color("43a047"))
	ci.draw_circle(Vector2(10, -16), 3.5, Color("43a047"))

# --- Animais decorativos (bônus de Produtos nas plantações) ---

static func _quadruped(ci: CanvasItem, body: Color, spots: Color, head_dir: float) -> void:
	for x in [-8.0, -4.0, 5.0, 9.0]:
		ci.draw_line(Vector2(x, 2), Vector2(x, 10), body.darkened(0.3), 2.5)
	_outline(ci, PackedVector2Array([Vector2(-11, -8), Vector2(11, -8), Vector2(12, 3), Vector2(-11, 3)]), body, body.darkened(0.5))
	if spots != body:
		ci.draw_circle(Vector2(-4, -4), 3.0, spots)
		ci.draw_circle(Vector2(5, -1), 2.5, spots)
	var h := Vector2(14 * head_dir, -12)
	_outline(ci, PackedVector2Array([h + Vector2(-4, -4), h + Vector2(5, -2), h + Vector2(5, 4), h + Vector2(-4, 4)]), body, body.darkened(0.5))
	ci.draw_circle(h + Vector2(1, -1), 1.0, Color.BLACK)

static func _horse(ci: CanvasItem) -> void:
	_quadruped(ci, Color("8d5a2b"), Color("8d5a2b"), 1.0)
	ci.draw_line(Vector2(8, -10), Vector2(12, -16), Color("3e2723"), 2.5)
	ci.draw_line(Vector2(-11, -6), Vector2(-15, 4), Color("3e2723"), 2.5)

static func _cow(ci: CanvasItem) -> void:
	_quadruped(ci, Color("fafafa"), Color("212121"), 1.0)
	ci.draw_circle(Vector2(18, -10), 2.0, Color("f8bbd0"))

static func _crab(ci: CanvasItem) -> void:
	for x in [-1.0, 1.0]:
		for i in 3:
			ci.draw_line(Vector2(x * 6, 2 + i * 2), Vector2(x * 13, 6 + i * 3), Color("bf360c"), 1.5)
		ci.draw_line(Vector2(x * 7, -2), Vector2(x * 12, -10), Color("d84315"), 2.0)
		ci.draw_circle(Vector2(x * 13, -12), 3.5, Color("e64a19"))
	ci.draw_circle(Vector2(0, 2), 8.0, Color("e64a19"))
	for x in [-3.0, 3.0]:
		ci.draw_line(Vector2(x, -4), Vector2(x, -9), Color("bf360c"), 1.2)
		ci.draw_circle(Vector2(x, -9), 1.5, Color.BLACK)

static func _pelican(ci: CanvasItem) -> void:
	ci.draw_line(Vector2(-3, 4), Vector2(-3, 12), Color("ffa000"), 1.5)
	ci.draw_line(Vector2(3, 4), Vector2(3, 12), Color("ffa000"), 1.5)
	ci.draw_circle(Vector2(0, -2), 8.0, Color("fafafa"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-8, -4), Vector2(-14, 2), Vector2(-6, 4)]), Color("bdbdbd"))
	ci.draw_line(Vector2(4, -6), Vector2(6, -16), Color("fafafa"), 4.0)
	ci.draw_circle(Vector2(6, -18), 4.0, Color("fafafa"))
	_outline(ci, PackedVector2Array([Vector2(8, -19), Vector2(20, -16), Vector2(16, -11), Vector2(8, -15)]), Color("ffb300"), Color("a76b00"))
	ci.draw_circle(Vector2(6, -19), 1.0, Color.BLACK)

static func _chicken(ci: CanvasItem) -> void:
	ci.draw_line(Vector2(-2, 4), Vector2(-2, 10), Color("ffa000"), 1.5)
	ci.draw_line(Vector2(3, 4), Vector2(3, 10), Color("ffa000"), 1.5)
	ci.draw_circle(Vector2(0, -1), 7.0, Color("fafafa"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-6, -4), Vector2(-11, -10), Vector2(-8, -1)]), Color("eeeeee"))
	ci.draw_circle(Vector2(5, -8), 4.0, Color("fafafa"))
	ci.draw_circle(Vector2(5, -13), 2.0, Color("e53935"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(9, -9), Vector2(12, -8), Vector2(9, -6)]), Color("ffa000"))
	ci.draw_circle(Vector2(6, -9), 0.9, Color.BLACK)


# --- Barcos de pesca (ficam sobre a boia) ---

static func _hull(ci: CanvasItem, hull: Color, stripe: Color, length: float) -> void:
	for i in 3:
		ci.draw_arc(Vector2(-length * 0.6 + i * length * 0.6, 15), 6.0, PI, TAU, 8, Color("29b6f6"), 2.0)
	_outline(ci, PackedVector2Array([Vector2(-length, -2), Vector2(length, -2), Vector2(length - 6, 10), Vector2(-length + 5, 10)]), hull)
	ci.draw_line(Vector2(-length + 1, 1), Vector2(length - 1, 1), stripe, 2.5)

static func _sun_ray_boat(ci: CanvasItem) -> void:
	# Barquinho amarelo com vela de sol: pesca rápida.
	ci.draw_line(Vector2(0, -2), Vector2(0, -24), Color("5d4037"), 2.0)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(1, -23), Vector2(13, -5), Vector2(1, -5)]), Color("fff8e1"))
	ci.draw_circle(Vector2(6, -11), 3.0, Color("ffb300"))
	_hull(ci, Color("fdd835"), Color("fb8c00"), 15.0)

static func _atlantis_boat(ci: CanvasItem) -> void:
	# Traineira azul com cabine e guincho de rede.
	ci.draw_rect(Rect2(-12, -14, 12, 12), Color("eceff1"))
	ci.draw_rect(Rect2(-10, -11, 8, 4), Color("4fc3f7"))
	ci.draw_line(Vector2(6, -2), Vector2(10, -22), Color("455a64"), 2.0)
	ci.draw_line(Vector2(10, -22), Vector2(17, -4), Color("90a4ae"), 1.0)
	ci.draw_rect(Rect2(13, -6, 6, 4), Color("8d6e63"))
	_hull(ci, Color("1565c0"), Color("e3f2fd"), 19.0)

static func _sea_queen_boat(ci: CanvasItem) -> void:
	# Barco grande branco e vermelho, com coroa dourada na cabine.
	ci.draw_rect(Rect2(-14, -16, 18, 14), Color("fafafa"))
	ci.draw_rect(Rect2(-11, -20, 12, 4), Color("e53935"))
	for x in [-11.0, -6.0, -1.0]:
		ci.draw_rect(Rect2(x, -12, 3, 4), Color("4fc3f7"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-9, -20), Vector2(-8, -26), Vector2(-5, -22), Vector2(-4, -27), Vector2(-3, -22), Vector2(0, -26), Vector2(1, -20)]), Color("ffd54f"))
	ci.draw_line(Vector2(9, -2), Vector2(9, -20), Color("455a64"), 2.0)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(9, -20), Vector2(16, -18), Vector2(9, -16)]), Color("e53935"))
	_hull(ci, Color("c62828"), Color("fafafa"), 21.0)


# --- Edifícios públicos ---

static func _civic_block(ci: CanvasItem, w: float, top: float, wall: Color, roof: Color) -> void:
	# Bloco de prédio com faixa de telhado; base em y = 14.
	_outline(ci, PackedVector2Array([Vector2(-w, top), Vector2(w, top), Vector2(w, 14), Vector2(-w, 14)]), wall)
	_outline(ci, PackedVector2Array([Vector2(-w - 2, top - 4), Vector2(w + 2, top - 4), Vector2(w + 2, top), Vector2(-w - 2, top)]), roof)

static func _windows_row(ci: CanvasItem, w: float, y: float, col: Color = Color("81d4fa")) -> void:
	var n := int(w / 5.0)
	for i in n:
		ci.draw_rect(Rect2(-w + 3 + i * (2 * w - 4) / n, y, 4, 4), col)

static func _city_hall(ci: CanvasItem) -> void:
	# Prefeitura: prédio claro de colunas com cúpula cinza e bandeira.
	_civic_block(ci, 16, -6, Color("efebe9"), Color("bcaaa4"))
	for x in [-12.0, -6.0, 6.0, 12.0]:
		ci.draw_rect(Rect2(x - 1.5, -2, 3, 14), Color.WHITE)
	ci.draw_rect(Rect2(-3, 2, 6, 12), Color("6d4c41"))
	ci.draw_rect(Rect2(-8, -14, 16, 4), Color("efebe9"))
	ci.draw_circle(Vector2(0, -16), 7.0, Color("90a4ae"))
	ci.draw_rect(Rect2(-8, -16, 16, 6), Color("efebe9"))
	ci.draw_line(Vector2(0, -23), Vector2(0, -30), Color("455a64"), 1.2)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -30), Vector2(7, -28), Vector2(0, -26)]), Color("43a047"))
	ci.draw_rect(Rect2(-18, 12, 36, 3), Color("d7ccc8"))

static func _chocolate_fountain(ci: CanvasItem) -> void:
	# Fonte de chocolate em três bacias, com doces em volta.
	_ground(ci, 22, 11, Color("f8bbd0"))
	for b in [[Vector2(0, 4), 16.0], [Vector2(0, -6), 10.0], [Vector2(0, -14), 5.0]]:
		var c: Vector2 = b[0]
		var r: float = b[1]
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-r, 0), c + Vector2(r, 0), c + Vector2(r * 0.8, 4), c + Vector2(-r * 0.8, 4)]), Color("eceff1"))
		ci.draw_rect(Rect2(c.x - r * 0.8, c.y - 3, r * 1.6, 3), Color("6d4c41"))
	ci.draw_line(Vector2(0, -20), Vector2(0, 4), Color("5d4037"), 2.0)
	for p in [Vector2(-18, 6), Vector2(18, 6), Vector2(-12, 10), Vector2(12, 10)]:
		ci.draw_circle(p, 2.5, Color("e53935") if p.y < 8 else Color("43a047"))

static func _post_office(ci: CanvasItem) -> void:
	_civic_block(ci, 15, -8, Color("eceff1"), Color("1565c0"))
	ci.draw_rect(Rect2(-15, -4, 30, 4), Color("fdd835"))
	_windows_row(ci, 15, 2)
	ci.draw_rect(Rect2(-3, 6, 6, 8), Color("1565c0"))
	_outline(ci, PackedVector2Array([Vector2(-6, -20), Vector2(6, -20), Vector2(6, -13), Vector2(-6, -13)]), Color.WHITE, Color("1565c0"))
	ci.draw_polyline(PackedVector2Array([Vector2(-6, -20), Vector2(0, -16), Vector2(6, -20)]), Color("1565c0"), 1.0)

static func _fire_station(ci: CanvasItem) -> void:
	_civic_block(ci, 17, -10, Color("c62828"), Color("eceff1"))
	_windows_row(ci, 17, -6, Color("fff59d"))
	for x in [-14.0, 2.0]:
		ci.draw_rect(Rect2(x, 0, 12, 14), Color("eceff1"))
		for y in [3.0, 7.0, 11.0]:
			ci.draw_line(Vector2(x, y), Vector2(x + 12, y), Color("90a4ae"), 1.0)
	ci.draw_rect(Rect2(-3, -20, 6, 10), Color("b71c1c"))
	ci.draw_circle(Vector2(0, -22), 3.0, Color("fdd835"))

static func _emergency_room(ci: CanvasItem) -> void:
	_civic_block(ci, 15, -10, Color("fafafa"), Color("90a4ae"))
	_windows_row(ci, 15, -6)
	ci.draw_rect(Rect2(-10, 2, 12, 12), Color("b3e5fc"))
	ci.draw_rect(Rect2(6, -2, 8, 8), Color.WHITE)
	ci.draw_rect(Rect2(9, -1, 2, 6), Color("e53935"))
	ci.draw_rect(Rect2(7, 1, 6, 2), Color("e53935"))
	ci.draw_rect(Rect2(-16, 12, 32, 3), Color("e53935"))

static func _school(ci: CanvasItem) -> void:
	_civic_block(ci, 18, -6, Color("ffcc80"), Color("8d6e63"))
	_windows_row(ci, 18, -2)
	_windows_row(ci, 18, 5)
	_outline(ci, PackedVector2Array([Vector2(-6, -10), Vector2(0, -20), Vector2(6, -10)]), Color("8d6e63"))
	ci.draw_rect(Rect2(-4, -10, 8, 6), Color("ffcc80"))
	ci.draw_circle(Vector2(0, -13), 2.5, Color.WHITE)
	ci.draw_line(Vector2(0, -21), Vector2(0, -28), Color("455a64"), 1.2)
	ci.draw_circle(Vector2(0, -28), 2.0, Color("fdd835"))
	ci.draw_rect(Rect2(-3, 8, 6, 6), Color("5d4037"))

static func _radio_station(ci: CanvasItem) -> void:
	_civic_block(ci, 14, -4, Color("eceff1"), Color("7e57c2"))
	_windows_row(ci, 14, 1)
	ci.draw_rect(Rect2(-3, 8, 6, 6), Color("5e35b1"))
	# Antena treliçada com luz vermelha no topo.
	ci.draw_line(Vector2(4, -8), Vector2(9, -30), Color("e53935"), 1.5)
	ci.draw_line(Vector2(14, -8), Vector2(9, -30), Color("e53935"), 1.5)
	for y in [-13.0, -19.0, -25.0]:
		ci.draw_line(Vector2(9 - (y + 30) * 0.22, y), Vector2(9 + (y + 30) * 0.22, y), Color("eceff1"), 1.0)
	ci.draw_circle(Vector2(9, -31), 2.0, Color("ff1744"))
	ci.draw_arc(Vector2(9, -31), 5.0, -2.4, -0.7, 6, Color("b39ddb"), 1.0)

static func _police_station(ci: CanvasItem) -> void:
	_civic_block(ci, 16, -10, Color("cfd8dc"), Color("1a237e"))
	_windows_row(ci, 16, -6)
	_windows_row(ci, 16, 0)
	ci.draw_rect(Rect2(-4, 6, 8, 8), Color("1a237e"))
	_outline(ci, PackedVector2Array([Vector2(0, -22), Vector2(5, -19), Vector2(4, -13), Vector2(0, -11), Vector2(-4, -13), Vector2(-5, -19)]), Color("fdd835"), Color("1a237e"))
	ci.draw_rect(Rect2(-16, -16, 3, 2), Color("e53935"))
	ci.draw_rect(Rect2(13, -16, 3, 2), Color("1e88e5"))


static func _baby_store(ci: CanvasItem) -> void:
	# Loja de bebê: azul-bebê e rosa, com um carrinho de bebê no letreiro.
	_storefront(ci, Color("e1f5fe"), Color("4fc3f7"), Color("f8bbd0"), Color("b3e5fc"))
	ci.draw_arc(Vector2(0, -19), 6.0, PI, TAU, 10, Color("f48fb1"), 3.0)
	ci.draw_line(Vector2(-6, -19), Vector2(6, -19), Color("f48fb1"), 2.0)
	ci.draw_line(Vector2(6, -19), Vector2(9, -24), Color("90a4ae"), 1.5)
	ci.draw_circle(Vector2(-4, -15), 2.0, Color("546e7a"))
	ci.draw_circle(Vector2(4, -15), 2.0, Color("546e7a"))


# --- Expansões e árvores-obstáculo ---

static func _expansion(ci: CanvasItem) -> void:
	# Aba Expansões: um lote de terra com setas saindo para os quatro lados.
	var land := PackedVector2Array([Vector2(0, -10), Vector2(18, -1), Vector2(0, 8), Vector2(-18, -1)])
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -7), Vector2(18, 2), Vector2(0, 11), Vector2(-18, 2)]), Color("4b6f22"))
	ci.draw_colored_polygon(land, Color("7cb342"))
	var outline := land.duplicate()
	outline.append(land[0])
	ci.draw_polyline(outline, Color("f5f5dc"), 1.5)
	for dir: Vector2 in [Vector2(-1, -0.5), Vector2(1, -0.5), Vector2(1, 0.5), Vector2(-1, 0.5)]:
		var tip := Vector2(0, -1) + dir * 20.0
		var side := Vector2(-dir.y, dir.x).normalized() * 4.0
		ci.draw_colored_polygon(PackedVector2Array([tip, tip - dir * 7.0 + side, tip - dir * 7.0 - side]), Color("ffd54f"))
	ci.draw_rect(Rect2(-1, -16, 2, 14), Color("6d4c41"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(1, -16), Vector2(10, -13), Vector2(1, -10)]), Color("e53935"))


static func _permit(ci: CanvasItem) -> void:
	# Habilitação: um documento com faixa azul, linhas de texto e um carimbo vermelho.
	ci.draw_rect(Rect2(-13, -17, 26, 32), Color(0, 0, 0, 0.2))
	ci.draw_rect(Rect2(-15, -19, 26, 32), Color("fffde7"))
	ci.draw_rect(Rect2(-15, -19, 26, 7), Color("1e88e5"))
	for y in [-7, -2, 3]:
		ci.draw_line(Vector2(-11, y), Vector2(7, y), Color("90a4ae"), 1.5)
	ci.draw_circle(Vector2(6, 9), 6.5, Color("e53935"))
	ci.draw_circle(Vector2(6, 9), 4.0, Color("fffde7"))
	ci.draw_circle(Vector2(6, 9), 2.5, Color("e53935"))


## Árvores-obstáculo: desenhadas com o ponto (0, 0) onde o tronco toca o chão (não no centro, como as outras).
static func _obstacle_pine(ci: CanvasItem) -> void:
	_ellipse(ci, Vector2(3, 0), 14, 6, Color(0, 0, 0, 0.22))
	ci.draw_rect(Rect2(-2.5, -12, 5, 12), Color("5d4037"))
	for tier: Array in [[-6.0, 17.0, -30.0], [-20.0, 14.0, -44.0], [-33.0, 10.0, -58.0]]:
		var base: float = tier[0]
		var w: float = tier[1]
		var top := Vector2(0, tier[2])
		ci.draw_colored_polygon(PackedVector2Array([top, Vector2(w, base), Vector2(0, base + 3)]), Color("1b5e20"))
		ci.draw_colored_polygon(PackedVector2Array([top, Vector2(0, base + 3), Vector2(-w, base)]), Color("2e7d32"))
		ci.draw_line(top, Vector2(-w * 0.55, base - 2), Color("43a047"), 1.5)


static func _obstacle_round(ci: CanvasItem) -> void:
	_ellipse(ci, Vector2(3, 0), 16, 7, Color(0, 0, 0, 0.22))
	ci.draw_rect(Rect2(-3, -18, 6, 18), Color("6d4c41"))
	ci.draw_line(Vector2(0, -14), Vector2(-6, -22), Color("6d4c41"), 2.0)
	for c: Array in [[Vector2(-9, -25), 11.0], [Vector2(9, -25), 11.0], [Vector2(0, -34), 13.0], [Vector2(0, -22), 11.0]]:
		ci.draw_circle(c[0] + Vector2(1.5, 1.5), c[1], Color("827717"))
	for c: Array in [[Vector2(-9, -26), 10.0], [Vector2(9, -26), 10.0], [Vector2(0, -35), 12.0], [Vector2(0, -24), 10.0]]:
		ci.draw_circle(c[0], c[1], Color("afb42b"))
	for c: Array in [[Vector2(-7, -31), 6.0], [Vector2(-2, -40), 5.0], [Vector2(5, -30), 4.0]]:
		ci.draw_circle(c[0], c[1], Color("cddc39"))


static func _obstacle_slim(ci: CanvasItem) -> void:
	_ellipse(ci, Vector2(2, 0), 9, 4, Color(0, 0, 0, 0.22))
	ci.draw_rect(Rect2(-1.5, -9, 3, 9), Color("5d4037"))
	_ellipse(ci, Vector2(0.5, -30), 8.5, 23, Color("33691e"))
	_ellipse(ci, Vector2(-1, -31), 7, 21.5, Color("689f38"))
	_ellipse(ci, Vector2(-3, -35), 3, 13, Color("8bc34a"))


static func _ellipse(ci: CanvasItem, c: Vector2, rx: float, ry: float, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in 20:
		var a := TAU * i / 20.0
		pts.append(c + Vector2(cos(a) * rx, sin(a) * ry))
	ci.draw_colored_polygon(pts, col)
