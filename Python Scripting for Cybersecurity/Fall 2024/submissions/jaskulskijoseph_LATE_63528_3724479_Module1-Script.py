#Test2

#Modules
import socket
import platform
import os

#Get the Computer Name
print("Computer Name")
print("-------------")
us = platform.freedesktop_os_release()
user = us.get('NAME')
print(user)
print(" ")

#Get the local IP Address
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.connect(('8.8.8.8', 1))
local_ip_address = s.getsockname()[0]
print("IP Address")
print("----------")
print(local_ip_address)
print(" ")

#Get the OS Hostname
myname = os.uname()[1]
print("OS Hostname")
print("--------")
print(myname)
print(" ")

#Get the Version
print("Version")
print("--------")
ver = platform.freedesktop_os_release()
version = ver.get('VERSION')
print(version)

#Send ouput to a file, tried numerous ways still missing something
#import subprocess
#with open('Homework-ExtraCredit.txt', 'w+') as output:
 #   subprocess.call(["python","./#Test2.py"], stdout=output);

