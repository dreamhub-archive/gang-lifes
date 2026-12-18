turf
	bricks
		icon = 'turfs.dmi'
		icon_state = "bricks"
		density = 1
	redwall
		icon = 'colors.dmi'
		icon_state = "red"
		density = 1
	bluewall
		icon = 'colors.dmi'
		icon_state = "blue"
		density = 1
	cliff1
		icon = 'turfs.dmi'
		icon_state = "cliff1"
		density = 1
	darklingstatue
		icon = 'turfs.dmi'
		icon_state = "darklingstatue"
		density = 1
	grass
		icon = 'grass.dmi'
		icon_state = ""
	sand
		icon = 'grass.dmi'
		icon_state = "sand"
	sidebrickspath
		icon = 'turfs.dmi'
		icon_state = "sidebricks"
	water
		icon = 'turfs.dmi'
		icon_state = "water"
		density = 1
	floor
		icon = 'turfs.dmi'
		icon_state = "floor"
	mountainfloor
		icon = 'turfs.dmi'
		icon_state = "mountainground"
	silverfloor
		icon = 'turfs.dmi'
		icon_state = "darksilverfloor"
	door
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
	stool
		icon = 'turfs.dmi'
		icon_state = "stool"
		density = 0
	pot
		icon = 'turfs.dmi'
		icon_state = "pot"
		density = 0
	bed
		icon = 'turfs.dmi'
		icon_state = "bed"
		density = 0
	bucket
		icon = 'turfs.dmi'
		icon_state = "bucket"
		density = 0
	openwindow
		icon = 'turfs.dmi'
		icon_state = "opendwindow"
	tree
		icon = 'turfs.dmi'
		icon_state = "tree"
		density = 1
	counterleft
		icon = 'turfs.dmi'
		icon_state = "counterleft"
		density = 1
	countermid
		icon = 'turfs.dmi'
		icon_state = "countermid"
		density = 1
	counterright
		icon = 'turfs.dmi'
		icon_state = "counterright"
		density = 1
	stairs1
		icon = 'turfs.dmi'
		icon_state = "steps1"
	worldsfirstbuildingenter
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
		Enter()
			usr.loc=locate(8,90,2)
	charityenter
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
		Enter()
			usr.loc=locate(99,96,2)
	charityexit
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
		Enter()
			usr.loc=locate(54,43,3)
	cityvilleenter
		icon = 'turfs.dmi'
		icon_state = "path"
		density = 1
		Enter()
			usr.loc=locate(1,40,3)
	cityvilleexit
		icon = 'turfs.dmi'
		icon_state = "path"
		density = 1
		Enter()
			usr.loc=locate(100,47,1)
	barberenter
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
		Enter()
			usr.loc=locate(5,95,4)
	barberexit
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
		Enter()
			usr.loc=locate(35,50,3)
	hospitalenter
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
		Enter()
			usr.loc=locate(6,75,4)
	hospitalexit
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
		Enter()
			usr.loc=locate(17,41,3)
	worldsfirstbuildingexit
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 1
		Enter()
			usr.loc=locate(35,27,1)
	stonepath
		icon = 'turfs.dmi'
		icon_state = "path"
	desk
		icon = 'turfs.dmi'
		icon_state = "normaltable"
		density = 1
	testinghall
		icon = 'turfs.dmi'
		icon_state = "steps1"
		density = 1
		Enter()
			usr.loc=locate(30,96,2)
	testinghallout
		icon = 'turfs.dmi'
		icon_state = "steps"
		density = 1
		Enter()
			usr.loc=locate(2,97,2)
	noobsign
		icon = 'turfs.dmi'
		icon_state = "sign1"
		density = 1
		verb
			read()
				set src in oview(1)
				usr<<"<b>to load a saved game goup to that building and at the far north there is a load sign.</b>"