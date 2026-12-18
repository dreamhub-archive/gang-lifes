mob/var/Yen = 999999999   // yen??? 0.o  change it to whatever u want
mob/var/goldinbank = 0

mob/Banker//guy that keeps your money
	name = "Banker"
	icon = 'banker.dmi'
	icon_state = ""
	HP = 999999999999999999999999
	verb
		Deposit()
			set src in oview(2)
			set category = "Bank"
			var/heh = input("You have [usr.Yen] yen. How much do you wish to deposit?","Deposit") as num
			if (heh < 0)
				alert("Don't try cheating me!","Bank Keeper")
				return()
			if (heh > usr.Yen)
				alert("You don't have that much yen!", "Deposit")
				return()

			usr << "You deposit [heh] gold."
			usr.Yen -= heh
			usr.goldinbank += heh
			return()

		Withdraw()
			set src in oview(2)
			set category = "Bank"
			var/heh = input("You have [usr.goldinbank] gold in the bank. How much do you wish to withdraw?","Withdraw") as num
			if (heh < 0)
				alert("You can't withdraw less then 1 yen!","Bank Keeper")
				return()
			if (heh > usr.goldinbank)
				alert("You don't have that much yen in the bank!", "Bank Keeper")
				return()

			usr << "You withdraw [heh] gold."
			usr.Yen += heh
			usr.goldinbank -= heh
			return()

		CheckBalance()
			set src in oview(2)
			set category = "Bank"
			set name = "Check Balance"
			usr << "You have [usr.goldinbank] gold in the bank."

obj
	var
		price
mob
	Merchant2
		name = "Sales person"
		icon = 'salesman.dmi'
		icon_state = ""
		HP = 999999999999999999999999
		verb
			Sell(obj/O in usr.contents)
				set src in oview(3)
				switch(input("Are you sure you want to sell the [O] for [O.price]?")in list("Yes","No"))
					if("Yes")
						usr.Yen += O.price
						del(O)
					if("No")
						usr<<"Ok"
			Buy()
				set src in oview(3)
				switch(input("What would you like to buy today??")in list("apple - 100","Simple clothing - 500","cigarettes - 200","pants - 500","shirt - 1000","Nothing"))
					if("apple - 100")
						if(usr.Yen >= 100)
							usr.Yen -= 100
							var/obj/Apple/APP = new/obj/Apple
							APP.loc = usr
					if("Simple clothing - 500")
						if(usr.Yen >= 500)
							usr.Yen -= 500
							var/obj/basicsuit/BS = new/obj/basicsuit
							BS.loc = usr
					if("cigarettes - 200")
						if(usr.Yen >= 200)
							usr.Yen -= 200
							var/obj/cigarettes/CR = new/obj/cigarettes
							CR.loc = usr
					if("pants - 500")
						if(usr.Yen >= 200)
							usr.Yen -= 200
							var/obj/Pants/PT = new/obj/Pants
							PT.loc = usr
					if("shirt - 1000")
						if(usr.Yen >= 200)
							usr.Yen -= 200
							var/obj/Shirt/SH = new/obj/Shirt
							SH.loc = usr
						else
							usr<<"Not enough money!"
					if("Nothing")
						return
mob/var
	Ohair
	hair
	rhair
	bhair
	ghair

mob
	hair_cutter
		icon = 'helper.dmi'
		verb
			Talk()
				set src in oview(2)
				set category ="Hair-cut"
				switch(input("hi. need a haircut??", text) in list ("Yes","No"))
					if ("Yes")
						switch(input("What hair style do you want? remember to undress before u take a haircut!", "Customization", text) in list ("spikey","messy","long"))
							if("Bald")
								usr.overlays = 0
								usr.hair = "Bald"
							if("spikey")
								usr.overlays = 0
								usr.hair = "spikey"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hairhero.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.Ohair = hairover
								usr.hair = usr.Ohair
								usr.overlays += usr.hair
							if("messy")
								usr.overlays = 0
								usr.hair = "messy"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hairmessy.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.Ohair = hairover
								usr.hair = usr.Ohair
								usr.overlays += usr.hair
							if("long")
								usr.overlays = 0
								usr.hair = "long"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hairlong.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.Ohair = hairover
								usr.hair = usr.Ohair
								usr.overlays += usr.hair
	Drugdiller
		name = "Drug Diller"
		icon = 'drug diller.dmi'
		icon_state = ""
		HP = 999999999999999999999999
		verb
			Sell(obj/O in usr.contents)
				set src in oview(3)
				switch(input("Are you sure you want to sell the [O] for [O.price]?")in list("Yes","No"))
					if("Yes")
						usr.Yen += O.price
						del(O)
					if("No")
						usr<<"Ok"
			Buy()
				set src in oview(3)
				switch(input("Wazzup? what d'ya wanna buy today")in list("Painkillers - 5000","LSD - 6000","cigarettes - 200","cocaine - 10000","shirt - 1000","Nothing"))
					if("Painkillers - 5000")
						if(usr.Yen >= 5000)
							usr.Yen -= 5000
							var/obj/Pills/PK = new/obj/Pills
							PK.loc = usr
					if("LSD - 6000")
						if(usr.Yen >= 6000)
							usr.Yen -= 6000
							var/obj/LSD/LSD = new/obj/LSD
							LSD.loc = usr
					if("cigarettes - 200")
						if(usr.Yen >= 200)
							usr.Yen -= 200
							var/obj/cigarettes/CR = new/obj/cigarettes
							CR.loc = usr
					if("cocaine - 10000")
						if(usr.Yen >= 10000)
							usr.Yen -= 10000
							var/obj/Cocaine/CN = new/obj/Cocaine
							CN.loc = usr
					if("shirt - 1000")
						if(usr.Yen >= 200)
							usr.Yen -= 200
							var/obj/Shirt/SH = new/obj/Shirt
							SH.loc = usr
						else
							usr<<"Not enough money!"
					if("Nothing")
						return
mob
	Doctor
		name = "Doctor"
		icon = 'doctor.dmi'
		icon_state = ""
		HP = 999999999999999999999999
		verb
			Sell(obj/O in usr.contents)
				set src in oview(3)
				switch(input("Are you sure you want to sell the [O] for [O.price]?")in list("Yes","No"))
					if("Yes")
						usr.Yen += O.price
						del(O)
					if("No")
						usr<<"Ok"
			Buy()
				set src in oview(3)
				switch(input("need medical treatment??it costs you know?")in list("Light potion - 500","potion - 800","Super potion - 1300","Detox - 3000","shirt - 1000","Nothing"))
					if("Light potion - 500")
						if(usr.Yen >= 500)
							usr.Yen -= 500
							var/obj/Spotion/SP = new/obj/Spotion
							SP.loc = usr
					if("potion - 800")
						if(usr.Yen >= 800)
							usr.Yen -= 800
							var/obj/potion/PN = new/obj/potion
							PN.loc = usr
					if("Super potion - 1300")
						if(usr.Yen >= 1300)
							usr.Yen -= 1300
							var/obj/Superpotion/SPP = new/obj/Superpotion
							SPP.loc = usr
					if("Detox - 3000")
						if(usr.Yen >= 3000)
							usr.Yen -= 3000
							var/obj/detox/DX = new/obj/detox
							DX.loc = usr
					if("shirt - 1000")
						if(usr.Yen >= 200)
							usr.Yen -= 200
							var/obj/Shirt/SH = new/obj/Shirt
							SH.loc = usr
						else
							usr<<"Not enough money!"
					if("Nothing")
						return
mob/helper
	helper
		icon = 'helper.dmi'
		verb
			Talk()
				set src in oview(1)
				set category ="helper"
				usr<<"welcome to 'Gang lifes' coded mapped and iconed by gogeta126."
				usr<<"the place youre at now, is your spawn point. and as long as youre here no one can attack you. But once you go outside this place you can come back only if you die. Ok. the building you see is the first building coded in this game. inside you can buy simple things like pants shirts etc. and upstairs you can take policeman test(dont take it if you prefer to be a gangster). if you hav any more questions talk to someone in-game :). ENJOY!"
mob
	sickguy
		icon = 'turfs.dmi'
		icon_state = "sickguy"
		verb
			Talk()
				set src in oview(1)
				set category ="sick guy"
				usr<<"*throws up*."
				usr<<"u better not end up like me......"