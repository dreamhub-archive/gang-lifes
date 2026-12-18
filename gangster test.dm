mob
	var
		cantest=1
		testing=0
		score=0

obj/GT
	Gangstertest
	name = "Gangster Test"
	icon = 'Test.dmi'
	verb
		TakeExam()
			set src in oview(1)
			usr.testing=1
			if(usr.cantest == 1)
				usr.cantest=0
				switch(input("Who is your worst enemy???","Worst enemy",) in list("Your mum","Civillians","Police","Other gang","None of the above"))
					if("Police")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Someone asks you for mercy. what do you do??","mercy!") in list("Kill them","Let them go"))
					if("Kill them")
						usr.score += 1
					else
						usr.score += 0
				switch(input("You see a pack of cigarettes what do you do?","fags",) in list("Return them to the owner","Leave them","Take them and use","Give them to the charity."))
					if("Take them and use")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Who is usually the cold blooded psycho??","psychopatic person",) in list("Policeman","Murderer","Pimp","Thief"))
					if("Murderer")
						usr.score += 1
					else
						usr.score += 0
				switch(input("How to treat an old lady?","old lady",) in list("Kill her and take her handbag","Help her cross the road","Ignore her","Rape her"))
					if("Kill her and take her handbag")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What is the name of the guy that sells drugs?","guy that sells drugs",) in list("Sales man","Hindu","drug diller","pharmacist","none of the above"))
					if("drug diller")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Who can you trust?","trust:",) in list("Your mum","your gang member","your gang leader","police","no one"))
					if("no one")
						usr.score += 1
						if(usr.score >= 5)
							usr<<"Congratulations you have passed the exam and are now a gangster!"
							usr.Rank ="Gangster"
							usr.testing=0
							world<<"[usr] is now a gangster"
						else
							usr<<"You have failed the Gangster exam!Better luck next time."
							usr.testing=0
							return
					else
						usr.score += 0
						if(usr.score >= 5)
							usr<<"Congratulations you have passed the Gangster exam and are now an Gangster!"
							usr.Rank ="Gangster"
							usr.testing=0
							world<<"[usr] is now a gangster"
							return
						else
							usr<<"You have failed the exam!Better luck next time."
							usr.testing=0
							sleep(8987.5)
							usr.cantest=1
			else
				usr<<"You must wait 15 minutes after takeing the test before you can take the Gangster exam again!"
				return


obj/PT
	Policetest
	name = "Policeman Test"
	icon = 'Test.dmi'
	verb
		TakeExam()
			set src in oview(1)
			usr.testing=1
			if(usr.cantest == 1)
				usr.cantest=0
				switch(input("Who is your worst enemy???","Worst enemy",) in list("Your mum","Civillians","Police","gangsters","None of the above"))
					if("gangsters")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Someone asks you for mercy. what do you do??","mercy!") in list("Kill them","Let them go"))
					if("Let them go")
						usr.score += 1
					else
						usr.score += 0
				switch(input("You see a pack of cigarettes what do you do?","fags",) in list("Return them to the owner","Leave them","Take them and use","Give them to the charity."))
					if("Leave them")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Who is usually the cold blooded psycho??","psychopatic person",) in list("Policeman","Murderer","Pimp","Thief"))
					if("Murderer")
						usr.score += 1
					else
						usr.score += 0
				switch(input("How to treat an old lady?","old lady",) in list("Kill her and take her handbag","Help her cross the road","Ignore her","Rape her"))
					if("Help her cross the road")
						usr.score += 1
					else
						usr.score += 0
				switch(input("What is the name of the guy that sells drugs?","guy that sells drugs",) in list("Sales man","Hindu","drug diller","pharmacist","none of the above"))
					if("drug diller")
						usr.score += 1
					else
						usr.score += 0
				switch(input("Who can you trust?","trust:",) in list("Your mum","your gang member","your gang leader","police","no one"))
					if("police")
						usr.score += 1
						if(usr.score >= 5)
							usr<<"Congratulations you have passed the exam and are now a policeman!"
							usr.Rank ="Policeman"
							usr.testing=0
							var/obj/policesuit/PS = new/obj/policesuit
							var/obj/Pbadge/PB = new/obj/Pbadge
							PS.loc = usr
							PB.loc = usr
							return
						else
							usr<<"You have failed the Police exam!Better luck next time."
							usr.testing=0
							return
					else
						usr.score += 0
						if(usr.score >= 5)
							usr<<"Congratulations you have passed the police exam and are now an policeman!"
							usr.Rank ="Policeman"
							usr.testing=0
							var/obj/policesuit/PS = new/obj/policesuit
							var/obj/Pbadge/PB = new/obj/Pbadge
							PS.loc = usr
							PB.loc = usr
							return
						else
							usr<<"You have failed the exam!Better luck next time."
							usr.testing=0
							sleep(8987.5)
							usr.cantest=1
			else
				usr<<"You must wait 15 minutes after takeing the test before you can take the police exam again!"
				return