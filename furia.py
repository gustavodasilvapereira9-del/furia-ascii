#!/usr/bin/env python3
"""FURIA 2026 - ASCII terminal banner. Fan-made, unofficial project."""

import shutil

RESET = "\033[0m"
GREEN = "\033[1;32m"
WHITE = "\033[1;37m"
YELLOW = "\033[1;33m"
CYAN = "\033[1;36m"
DIM = "\033[2m"

WIDTH = min(shutil.get_terminal_size((80, 24)).columns, 80)

def main():
    print()
    print(CYAN + "═" * WIDTH + RESET)
    print(GREEN + r"""
  ███████╗██╗   ██╗██████╗ ██╗ █████╗
  ██╔════╝██║   ██║██╔══██╗██║██╔══██╗
  █████╗  ██║   ██║██████╔╝██║███████║
  ██╔══╝  ██║   ██║██╔══██╗██║██╔══██║
  ██║     ╚██████╔╝██║  ██║██║██║  ██║
  ╚═╝      ╚═════╝ ╚═╝  ╚═╝╚═╝╚═╝  ╚═╝
""" + RESET)
    print(YELLOW + "                 FURIA 2026" + RESET)
    print(CYAN + "═" * WIDTH + RESET)

    players = [
        ("FALLEN", "BRASIL", "BR"),
        ("KSCERATO", "BRASIL", "BR"),
        ("YUURIH", "BRASIL", "BR"),
        ("YEKINDAR", "LETÔNIA", "LV"),
        ("MOLODOY", "CAZAQUISTÃO", "KZ"),
    ]

    for name, country, code in players:
        print()
        print(GREEN + f"  +-------+\n  |  {code}   |\n  +-------+" + RESET)
        print(WHITE + f"    {name}" + RESET)
        print(CYAN + f"    {country}" + RESET)

    print()
    print(CYAN + "═" * WIDTH + RESET)
    print(YELLOW + "     THE PANTHERS NEVER BACK DOWN" + RESET)
    print(DIM + "          FURIA ESPORTS | CS2" + RESET)
    print(CYAN + "═" * WIDTH + RESET)
    print()

if __name__ == "__main__":
    main()
