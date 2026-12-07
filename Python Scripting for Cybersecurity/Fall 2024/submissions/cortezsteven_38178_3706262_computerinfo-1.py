#import statements
import socket
import requests
import distro

#Functions


def main () :
    file = open("LM1-Report.txt", "x")
    #This gets the local host name and prints
    hostname = socket.gethostname()
    printAndWrite("Computer Name", hostname, file)

    #This gets IP Address and prints
    response = requests.get('https://api.ipify.org')
    ipaddr  = response.text
    printAndWrite("IP Address", ipaddr, file)

    #This get OS Name and prints
    dist = distro.name()
    printAndWrite("OS Name", dist, file)

    #This gets OS Version and prints
    osver = distro.version()
    printAndWrite("OS Version", osver, file)

    file.close()

    return 0

#This function prints and writes the printing portion and writes to a text file
def printAndWrite(componentName, value, file):
    print(f"{componentName}\n")
    file.write(f"{componentName}\n")
    print(f"---------------------\n")
    file.write(f"---------------------\n")
    print(f"{value}\n\n")
    file.write(f"{value}\n\n")

#This runs main function
if __name__ == "__main__":
    main()
