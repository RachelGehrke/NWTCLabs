#import statements

import platform
import os
import socket


#functions

#get computer name
computer_name = socket.gethostname()

#get IP address
ip_address = socket.gethostbyname(computer_name)

#get OS name
os_name = platform.system()

#get OS version
os_version = platform.version()

#code

#print information
print("Computer Information")
print("--------------------")
print(f"Computer name: {computer_name}")
print(f"IP Address: {ip_address}")
print(f"OS Name: {os_name}")
print(f"OS Version: {os_version}")

#extra credit

#write information to computerinfo.txt file
with open("computerinfo.txt", "w") as file:
    file.write("Computer Information\n")
    file.write("--------------------\n")
    file.write(f"Computer name: {computer_name}\n")
    file.write(f"IP Address: {ip_address}\n")
    file.write(f"OS Name: {os_name}\n")
    file.write(f"OS Version: {os_version}\n")
