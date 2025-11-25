# FPGA Space Invaders

A hardware-based recreation of the classic **Space Invaders** game implemented on an FPGA.  
The system uses a **PS/2 keyboard** for input and a **VGA monitor** for graphics output, combining custom digital logic modules with third-party IP cores.  
Based on the project report provided. :contentReference[oaicite:2]{index=2}

---

## Project Overview

This project implements a fully functional retro-style Space Invaders game on an FPGA.  
The objective was to explore digital systems design by building a complete interactive gaming system using hardware modules.

The game features:
- Player movement and shooting  
- Enemy movement and random enemy projectiles  
- Collision detection  
- Score system  
- Victory and defeat screens  
- Keyboard input handling  
- VGA graphics output  

All gameplay logic is controlled through a **finite state machine** that manages menu navigation, game state, and end-of-game screens.

---

## System Architecture

The project is composed of several custom hardware modules (Verilog/VHDL), including:

### **Controller (State Machine)**
Handles all game states:
- 0 — Main Menu  
- 1 — Gameplay  
- 2 — Victory Screen  
- 3 — Defeat Screen  
- 4 — Highscores Screen  

### **Gameplay Module**
Integrates all components:
- Player ship coordinates  
- Enemy formation  
- Bullet movement logic  
- Collision detection  
- Score updates  

### **Player Ship**
Controlled with the PS/2 keyboard:
- `A` = move left  
- `D` = move right  
- `W` = shoot  

### **Player Bullet**
- Moves vertically  
- One bullet at a time  
- Reset when hitting enemy or exiting screen  

### **Enemy Bullets**
- Random firing  
- Up to 3 simultaneous projectiles  
- Uses clock divider for animation  

### **Victory & Defeat Screens**
Display score and return to menu via Enter.  

### **Highscores (Structure Only)**
The logic was planned but not fully implemented.  

---

## Third-Party IP Cores Used

From **Altera UP-Core Library**:

- **PS/2 Keyboard Interface** — reads make/break scan codes  
- **Character ROM** — 8×8 pixel matrix text  
- **VGA Sync Module** — generates 640×480 @ 60Hz signals  
- **Clock Divider (CLK DIV)** — produces frequency options for animations  
- **7-Segment Decoder** — displays current game state for debugging  

---

## Controls

- `1` → Start Game  
- `2` → Highscores Screen  
- `A` → Move Left  
- `D` → Move Right  
- `W` → Shoot  
- `Enter` → Return to main menu (after win/lose)  

---

## Hardware Requirements

- FPGA development board (Altera/Intel recommended)  
- PS/2 keyboard  
- VGA monitor  
- UP-Core IP library  
- 50 MHz base clock  

---

## Features

- Fully hardware-based game logic  
- Collision detection  
- 24 enemies  
- Score tracking  
- Clean modular architecture  
- Real-time VGA rendering  
- Custom clock-divided animation speeds  

---

## Conclusion

The project demonstrates the integration of multiple hardware modules into a cohesive, functional game system.  
Despite the highscores module not being fully completed, all core gameplay logic, graphics, and user interaction work as intended.  
The project showcases the power of FPGAs for real-time digital design and gaming applications.  

---
