//This is a test world created by Minh on 3/24/07.
mob/var
	Rank = "Civilian"
	Deaths=0
	Kills=0
world
	hub = "Gogeta126.ganglifes"
	name = "Gang lifes"
	status = "Still early alpha!"
mob
	icon = 'malehuman.dmi'		//make it so all mobs will be created with the person icon
	var
		HP = 30		//define a new variable called HP, with a value of 30
		maxHP = 30
	Login()
		icon_state = gender	//when a player logs in, get them the right icon state for
		..()			//the gender of their key. Then call the parent!
		usr.HP = usr.maxHP
		usr.loc=locate(35,18,1)
		world<<"<b><font color = red>[usr] has logged in</font></b>"
		usr<<"<b><font color = red>dont forget to read the signs!!! there are often some useful information placed on them </b></font>"

	proc
		DeathCheck()				//check to see if an attack is deadly
			if (HP <= 0)			//if the defender's HP is low enough...
				world << "<b>[src] get killed by [usr]!</b>"	//give the death messaging
				usr.Kills+=1
				src.Deaths+=1
				usr.maxHP+=rand(1,10)
				usr.Respect+=rand(1,10)
				usr.Fistfighting+=rand(1,20)
				src.loc=locate(35,18,1)
				src.Respect-=rand(1,10)

client/Del()
	usr.overlays -= 'drunken eyes.dmi'
	usr.overlays -= 'smoking.dmi'
	world<<"<font size=1><font color =red><B>Info: <font color = white>[src] Logged out"
	del(src)
	return ..()
mob/Logout()
	world<<"<font size=1><font color =red><B>Info: <font color = white>[src] Logged out"
	del(src)
mob
	Logout()
		del(src)



