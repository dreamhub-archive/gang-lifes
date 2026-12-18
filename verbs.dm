	verb
		attack(mob/M as mob in oview(1))		//attack a mob within 1 tile of you
			usr.icon_state = "attack"
			usr << "You attack [M]!"	//send this message to the usr
			oview() << "[usr] attacks [M]!"	//send this message to everybody else
			var/damage = usr.Fistfighting/2		//assign a random # to a new variable
			world << "[damage] damage!"	//tell the damage to the world
			M:HP -= damage			//take away the damage from M
			M:DeathCheck()			//check for death with a proc
			sleep(7)
			usr.icon_state = "male"
	verb
		say(msg as text)			//what the usr says is passed into "msg" as text
			set category = "Commands"
			view()<< "[usr]: [msg]"		//what user says is shown to all people on screen
	verb
		worldsay(msg as text)			//what the usr says is shown to all online players
			set category = "Commands"
			world << "<b><font color = blue>[usr]: [msg]</font></b>"		//the world sees chatroom-like output
	verb
		Send_File(mob/m in view(usr),F as file)
			set category = "Commands"
			switch(alert(m,"[usr] is trying to send you [F].  Do you accept the file?","**File Transfer**","Yes","No"))
				if("Yes")
					alert(usr,"[m] accepted the file","**File Accepted**")
					m<<ftp(F)
				if("No")
					alert(usr,"[m] declined the file","**File Declined**")
	verb
		emote(msg as text)
			set category = "Commands"
			world<< "<b>*[usr] [msg]*</b>"