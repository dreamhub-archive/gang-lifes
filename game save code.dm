mob
	proc
		LoadCharacter() // The load character proc
			var/savefile/F = new("players/[src.key].sav") // define the location of the save file
			var/X		// Defines a temporary X variable
			var/Y		// Defines a temporary Y variable
			var/Z		// Defines a temporary Z variable
			var/mob/newmob = new() // Initialize a new mob
			F["name"] >> key	// Load the name from the list into the character's name
			F["X"] >> X		// Load the X variable from the savefile to the temporary X variable
			F["Y"] >> Y		// Load the Y variable from the savefile to the temporary Y variable
			F["Z"] >> Z		// Load the Z variable from the savefile to the temporary Z variable
			F["Mob"] >> newmob	// Load all the mob data into the initialized mob
			newmob.loc = locate(X,Y,Z)	// Move the initialized mob to the last saved location
			newmob.client = src.client  // Set the mob's client to players client
turf/LoadChar
 // change the bmp to the bmp to your "Load Character" image
	Click()
		if(fexists("players/[usr.key].sav")) // check to see if the character has a savefile
			usr.LoadCharacter()	// Make a call to load the character
			world << "\[[world.name]]--> [usr.key] has logged in!"	// Announce to the world
																	// that the user logged in
			usr << "Welcome back to the game!" // Welcome the player
			return ..()
		else
			alert("You don't HAVE an old character here, or it isn't found in our databases!")
					// Uh oh! No player file found when they clicked Load!
			return ..()
		..()