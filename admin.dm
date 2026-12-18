//need some working GM verbs here -_-
mob/admin
	verb
		boot(mob/M in world)
			M<<"you are booted"
			del(M)
