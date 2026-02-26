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