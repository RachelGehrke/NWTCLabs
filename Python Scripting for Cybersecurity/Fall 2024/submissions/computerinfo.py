#import statements

#functions

#code
import socket
import platform
import os
# Gets the Computer Name
compname = socket.gethostname()
# Gets the IP Address
ipadd = socket.gethostbyname(compname)
# Gets the OS Name
osname = platform.system()
# Gets the OSVersion
osver = platform.version()

print("Computer Name")
print("----------")
print(compname)
print()
print("IP Address")
print("----------")
print(ipadd)
print()
print("OS Name")
print("---------")
print(osname)
print()
print("OS Version")
print("-----------")
print(osver)