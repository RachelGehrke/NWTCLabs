import platform 

import socket 

  

def get_computer_name(): 

    """Return the computer's network name.""" 

    return platform.node() 

  

def get_ip_address(): 

    """Return the computer's IP address.""" 

    try: 

        # Create a socket object 

        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s: 

            # Connect to an external address to determine the local IP address 

            s.connect(("8.8.8.8", 80)) 

            return s.getsockname()[0] 

    except Exception as e: 

        # Handle any errors that occur while retrieving the IP address 

        return f"Error retrieving IP address: {e}" 

  

def get_os_name(): 

    """Return the name of the operating system.""" 

    return platform.system() 

  

def get_os_version(): 

    """Return the version of the operating system.""" 

    return platform.version() 

  

def print_system_info(): 

    """Print the system information with headings.""" 

    # Create a dictionary with the information 

    info = { 

        "Computer Name": get_computer_name(), 

        "IP Address": get_ip_address(), 

        "OS Name": get_os_name(), 

        "OS Version": get_os_version() 

    } 

  

    # Print the information with headings 

    for heading, value in info.items(): 

        print(f"{heading}") 

        print(f"{'-' * len(heading)}") 

        print(value) 

        print()  # Print a blank line for separation 

  

if __name__ == "__main__": 

    print_system_info() 

 