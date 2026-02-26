# Polyglot Port Scanner

A hybrid networking tool built with **Bash** and **Python 3**. This project demonstrates the use of a shell-scripting wrapper to manage user flow and a Python backend to handle low-level TCP socket connections.



## Features
- **TCP Connect Scan**: Uses the `socket` library to identify open ports via a three-way handshake.
- **Hybrid Architecture**: Combines the speed of Bash for loops with the networking power of Python.
- **Colorized CLI**: Easy-to-read terminal output for identified open ports.

## Getting Started

### Prerequisites
- Python 3.x
- A Linux/Unix-based environment (or WSL on Windows)

### Installation
1. Clone the repository:
   ```bash
   git clone [https://github.com/PG-Show-N-Tell/polyglot-port-scanner.git](https://github.com/PG-Show-N-Tell/polyglot-port-scanner.git)

   cd polyglot-port-scanner

### Challenges & Learning Points

During the development of this project, I encountered and solved several real-world issues:

1. **Environment-Specific Commands**: When first running the tool, I encountered a `python3: command not found` error. I learned that different operating systems map the Python interpreter to different commands (`python` vs `python3`). I resolved this by identifying my local environment's alias and updating the Bash script accordingly.
2. **Bash-Python Interoperability**: I had to figure out how to pass variables from a Bash `for` loop into a Python script and capture the output back in the terminal. This taught me about exit codes and standard output (stdout).
3. **TCP Timeout Management**: Initially, the scan was too slow or would hang. I implemented a `0.8s` timeout in the Python `socket` logic to balance speed with network reliability.
