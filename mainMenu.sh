#!/bin/zsh

main_menu() {
	# This will set and clear colors using input.
	BLUE=$(tput setaf 4)
	GREEN=$(tput setaf 2)
	RED=$(tput setaf 5)
	NOCOLOR=$(tput sgr0)

	# This will set the menu color to Blue and setup the options in our Menu.
	echo $BLUE
	echo "Select an item from the Menu."
	echo "---------------------------------------------"

	menu_options=(
		"Ping Localhost"
		"Show Zsh Version"
		"Show Current Working Directory"
		"Quit"
	)

	# We will use the select command to build our menu with a case statement.

	select menu_option in "${menu_options[@]}"; do
		case $menu_option in
		"${menu_options[1]}")
			ping -c 3 127.0.0.1
			echo $GREEN
			echo "Successful ping of localhost"
			echo $NOCOLOR
			break
			;;
		"${menu_options[2]}")
			zshVersion=$(zsh --version)
			echo $RED
			echo "Version: $zshVersion"
			echo $NOCOLOR
			break
			;;
		"${menu_options[3]}")
			echo $GREEN
			echo "This is your current working directory: $PWD"
			echo $NOCOLOR
			break
			;;
		"${menu_options[4]}")
			echo $NOCOLOR
			exit
			;;
		*)
			echo $RED
			echo "Please enter a number between 1 and 4"
			echo $BLUE
			;;
		esac
	done
}

# We will call our function to be used in this sceipt.
main_menu