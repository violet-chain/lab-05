#!/bin/bash

# Display your public and private (local network) addresses 
show_ips() {
	# Get public IP 
	external_ip=$(curl -4s ifconfig.me)

	# Get private IP
	local_ip=$(ifconfig | grep 'inet ' | grep -v '127.0.0.1' | awk '{print $2}' | head -n1)

	# Display private IP 
	echo "My public IP address: $external_ip"

	# Display private IP 
	echo -e "My private IP address: $local_ip\n"
}

# Run a network scan of our local machine
scan_the_localhost() {
	# Scan localhost only for ethical scanning with permission
	target="127.0.0.1"

	# Present safe scanning options 
	echo " ===Nmap Scan Options for Localhost ($target)==="
	echo "[1] Basic Ping Scan (Host Discovery)"
	echo "[2] TCP Connect Scan (Top 10 Ports)"
	echo "[3] Service Version Detection (Running Software)"
	echo "[4] OS Detection [requires sudo] (Operating System)"
	echo "[5] Full Port Scan (All Ports)"
	echo "[6] Return to Main Menu"
	echo -n "Please choose an option"
	read choice
	
	#Perform the type of scan based on options
	case $choice in
		1) nmap -sn "$target";;
		2) nmap --top-ports 10 -sT "$target" ;;
		3) nmap -sV "$target" ;;
		4) sudo nmap -O "$target" ;;
		5) nmap -p- "$target" ;;
		6) echo -e "Returning to main menu...\n"; return
	esac
}

# Encrypt and decrypt a string
execute_cipher() {
	
	#Control Variable for the while loop
	run=true
	# loop cypher method until the user chooses to quit
	while $run; do
	# Prompt for the user
	read -p "Let's encrypt a string! Enter a string of your choice (or '0' to quit): " input
	#Check if the user entered '0' to exit
	if [[ "$input" == "0" ]]; then
		echo "Thank you! Bye!!" 
	# Stop the loop
		run=false
	else 
	#Encrypt the input
		encrypted=$(echo "$input" | tr 'a-zA-Z' 'd-za-cD-ZA-C')
	#Decrypt the encrypted input
		 decrypted=$(echo "$encrypted" | tr 'a-zA-Z' 'x-za-wX-ZA-W') 
	#Display the results
		echo "Encrypted: $encrypted" 
		echo "Decrypted: $decrypted" 
	 fi
	 done
}

# ===Main Menu Loop ===

# Display the machine username and the current date
whoami
date

# Display public and private IPs
show_ips

while true; do 
	#Display main menu options
	echo -e "\n===Main Menu==\n="
	echo "[1] Localhost Nmap Scan"
	echo "[2] Caeser Cipher"
	echo "[3] Exit"
	echo "Choose an option: "

	# Read user input
	read option
	
	# Call the corresponding function based on the user's input
	case $option in
	# run localhost scanning menu
	1) scan_the_localhost ;;
	# run execute_cipher command
	2) execute_cipher ;;
	# exit the whole script
	3) echo "Goodbye"; exit;;
	# handle a bad input
	*) echo "Bad input. Try Again" ;;
	esac

	echo
	read -p "Press enter to continue"
	done


