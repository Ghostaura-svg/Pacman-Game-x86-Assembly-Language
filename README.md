# PAC-MAN Game in x86 Assembly (MASM + Irvine32)
My 3rd Semester Project of Pac-Man Game in Assembly Language

A console-based implementation of the classic PAC-MAN game written in x86 Assembly Language using the MASM assembler and Irvine32 library. This project demonstrates low-level programming concepts including memory handling, procedures, keyboard input processing, and real-time game logic.

Developed as part of the Computer Organization and Assembly Language course.

# 📌Project Overview
This project recreates the PAC-MAN gameplay experience in a text-based console environment. The player navigates through a maze, collects dots, avoids ghosts, and attempts to win before losing all lives.

The project focuses on applying low-level programming skills such as:

Register and memory manipulation

Procedure-based assembly design

Keyboard interrupt handling

Console graphics rendering

Game loop control

Collision detection logic

# 🎮Game Features

🧩 Text-based maze rendering

👤 Player movement using arrow keys

👻 Two ghost enemies with chasing behavior

🔵 Dot collection system

❤️ Lives management

🧮 Score tracking

🏁 Win condition when all dots are collected

💀 Game Over when all lives are lost

📋 Main menu with options:

Start Game

Instructions

High Score (display)

Exit

# 🛠 Technologies Used

x86 Assembly Language

MASM (Microsoft Macro Assembler)

Irvine32 Library

Windows Console

# ▶️ How to Run

Requirements

Windows OS

MASM32 installed

Irvine32 library configured

Visual Studio / MASM build environment

# Commands To Run on Command-Line interface
ml /c /coff pacman.asm

link /SUBSYSTEM:CONSOLE pacman.obj

pacman.exe

(Note) If the game don't run on your device than run it on the Visual Studio Code with Extension MASM-Tasm


# Two Files Uploaded

code.asm (MASM32 File)

Code.text (Text File)
