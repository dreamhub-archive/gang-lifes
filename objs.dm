//used obj letters: just to keep a track ;)
//APP -apple
//BS -basicsuit
//CR -cigarettes
//SH -shirt
//PS -police suit
//PB -police badge
//PT -pants
//SH -shirt
//PK -painkillers
//LSD -LSD
//SP -small potion
//PN -potion
//SPP -super potion
obj
	Apple
		name = "Apple"
		icon = 'objs.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state="apple"
		price = 50
		verb
			Eat()
				usr<<"You eat an apple"
				usr.HP += 20
				usr.pissed-=1
				del(src)
			Look()
				usr<<"You see an apple."
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up an [src]"
obj
	Spotion
		name = "Small potion"
		icon = 'objs.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state="lighthealing"
		price = 250
		verb
			Eat()
				usr<<"You drink light potion"
				usr.HP += 50
				usr.pissed-=1
				del(src)
			Look()
				usr<<"You see a small potion."
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up an [src]"
obj
	potion
		name = "potion"
		icon = 'objs.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state="healing"
		price = 400
		verb
			Eat()
				usr<<"You drink a potion"
				usr.HP += 100
				usr.pissed-=2
				del(src)
			Look()
				usr<<"You see a  potion."
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up an [src]"
obj
	Superpotion
		name = "Super potion"
		icon = 'objs.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state="superhealing"
		price = 650
		verb
			Eat()
				usr<<"You drink super potion"
				usr.HP += 200
				usr.pissed-=3
				del(src)
			Look()
				usr<<"You see a super small potion."
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
	detox
		name = "Detox"
		icon = 'objs.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state="detox"
		price = 1500
		verb
			Eat()
				usr<<"You take some detox"
				usr.HP += 30
				usr.pissed=0
				del(src)
			Look()
				usr<<"You see detox."
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up an [src]"
obj
	Pbadge
		name = "Police badge"
		icon = 'police badge.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state=""
		verb
			Look()
				usr<<"You see a police badge. it poves you are a true policeman"
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
	policesuit
		name = "Police outfit"
		icon = 'policesuit.dmi'//dont have a base icon so cant make weights icon!lol
		worn = 0
		verb
			Wear()
				if(src.worn == 1)
					src:worn = 0
					usr.overlays -= 'policesuit.dmi'//temp icon
					usr << "You remove the [src.name]."
				else
					src:worn = 1
					usr.overlays += 'policesuit.dmi'
					icon_state = "shirt"
					usr << "You wear the [src.name]."
			Look()
				usr<<"This is a police suit.."
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
	var
		worn = 0
obj
	basicsuit
		name = "Normal outfit"
		icon = 'cloth.dmi'//dont have a base icon so cant make weights icon!lol
		worn = 0
		verb
			Wear()
				if(src.worn == 1)
					src:worn = 0
					usr.overlays -= 'cloth.dmi'//temp icon
					usr << "You remove the [src.name]."
				else
					src:worn = 1
					usr.overlays += 'cloth.dmi'
					usr << "You wear the [src.name]."
			Look()
				usr<<"This is a basic suit.."
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
	cigarettes
		name = "Cigarettes"
		icon = 'tabs.dmi'//dont have a base icon so cant make weights icon!lol
		worn = 0
		price = 25
		verb
			Use()
				if(src.worn == 1)
					src:worn = 0
					usr.overlays -= 'smoking.dmi'//temp icon
					usr << "You remove the [src.name]."
				else
					src:worn = 1
					usr.overlays += 'smoking.dmi'
					usr << "You use the [src.name]."
					usr.HP+= 20
					sleep(500)
					usr.overlays -= 'smoking.dmi'
					del(src)
			Look()
				usr<<"This is a pack of cigarettes."
			Drop()
				if(src:worn == 1)
					usr << "Not while its being used."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
mob
	var
	pissed = 0
obj
	Pills
		name = "Pain killers"
		icon = 'objs.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state="pills"
		verb
			Eat()
				if(usr.pissed == 10)
					usr<<"you overdosed!"
					usr.HP -= 200
				else
					usr<<"You take  couple of painkilers"
					usr.HP += 200
					usr.Respect += rand(40,70)
					usr.pissed += 1
					del(src)
			Look()
				usr<<"You see some painkillers."
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up an [src]"
obj
	LSD
		name = "LSD"
		icon = 'objs.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state="LSD"
		verb
			Eat()
				if(usr.pissed == 10)
					usr<<"you overdosed!"
					usr.HP -= 350
				else
					usr<<"You take some LSD"
					usr.HP += 350
					usr.Respect += rand(50,80)
					usr.pissed += 2
					del(src)
			Look()
				usr<<"You see some painkillers."
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up an [src]"
obj
	Cocaine
		name = "Cocaine"
		icon = 'objs.dmi'//dont have a base icon so cant make weights icon!lol
		icon_state="cocaine"
		verb
			Eat()
				if(usr.pissed == 10)
					usr<<"you overdosed!"
					usr.HP -= 1000
				else
					usr<<"You take some cocaine"
					usr.HP += 750
					usr.Respect += rand(80,110)
					usr.pissed += 4
					del(src)
			Look()
				usr<<"You see some cocaine powder."
			Drop()
				src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up an [src]"
obj
	blackmask
		name = "Gangster mask1"
		icon = 'Mask1.dmi'//dont have a base icon so cant make weights icon!lol
		worn = 0
		verb
			Wear()
				if(src.worn == 1)
					src:worn = 0
					usr.overlays -= 'Mask1.dmi'//temp icon
					usr << "You remove the [src.name]."
				else
					src:worn = 1
					usr.overlays += 'Mask1.dmi'
					usr << "You wear the [src.name]."
			Look()
				usr<<"This is a mask you can use for robberies.."
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
	Shirt
		name = "Shirt"
		icon = 'shirt.dmi'//dont have a base icon so cant make weights icon!lol
		worn = 0
		price = 500
		verb
			Wear()
				if(src.worn == 1)
					src:worn = 0
					usr.overlays -= 'shirt.dmi'//temp icon
					usr << "You remove the [src.name]."
				else
					src:worn = 1
					var/shirtred = input("How much red do you want?") as num
					var/shirtblue = input("How much blue do you want?") as num
					var/shirtgreen = input("How much green do you want?") as num
					var/shirtI = 'shirt.dmi'
					shirtI += rgb(shirtred,shirtgreen,shirtblue)
					usr.rshirt = shirtred
					usr.gshirt = shirtgreen
					usr.bshirt = shirtblue
					usr.overlays += shirtI
					usr.SI = shirtI
					usr << "You wear the [src.name]."
			Look()
				usr<<"This is a shirt."
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up some [src]"
mob/var
	rpants
	bpants
	gpants
	rshirt
	SI
	bshirt
	gshirt
	rshoes
	SHI
	bshoes
	gshoes
	rsshirt
	bsshirt
	gsshirt
	Picon
obj
	Pants
		name = "Pants"
		icon = 'pants.dmi'//dont have a base icon so cant make weights icon!lol
		worn = 250
		verb
			Wear()
				if(src.worn == 1)
					src:worn = 0
					usr.overlays -= 'pants.dmi'//temp icon
					usr << "You remove the [src.name]."
					usr.overlays -= usr.Picon
				else
					src:worn = 1
					var/pantsred = input("How much red do you want?") as num
					var/pantsblue = input("How much blue do you want?") as num
					var/pantsgreen = input("How much green do you want?") as num
					var/pantsI = 'pants.dmi'
					pantsI += rgb(pantsred,pantsgreen,pantsblue)
					usr.rpants = pantsred
					usr.gpants = pantsgreen
					usr.bpants = pantsblue
					usr.overlays += pantsI
					usr.Picon = pantsI
					usr << "You wear the [src.name]."
			Look()
				usr<<"These  are pants."
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y+1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up  [src]"


