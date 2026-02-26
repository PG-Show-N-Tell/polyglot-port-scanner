import socket
import sys

def scan_port(ip, port):
    """Attempts a TCP connection to a specific IP and port."""
    try:
        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
            s.settimeout(0.8)  # Balance between speed and accuracy
            # connect_ex returns 0 on success (Handshake complete)
            if s.connect_ex((ip, port)) == 0:
                return True
            return False
    except Exception:
        return False

if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(1)
    
    target_ip = sys.argv[1]
    target_port = int(sys.argv[2])

    if scan_port(target_ip, target_port):
        print("OPEN")
    else:
        print("CLOSED")