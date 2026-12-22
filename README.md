# Project 01 For APCS
### Name0: Steven Xie
### Name1: Warren Andrews
---

### Overview
Your mission is create either:
- Life-like cellular automata [life](https://en.wikipedia.org/wiki/Conway%27s_Game_of_Life), [life-like](https://en.wikipedia.org/wiki/Life-like_cellular_automaton), [demo](https://www.netlogoweb.org/launch#https://www.netlogoweb.org/assets/modelslib/Sample%20Models/Computer%20Science/Cellular%20Automata/Life.nlogo).
- Breakout/Arkanoid [demo 0](https://elgoog.im/breakout/)  [demo 1](https://www.crazygames.com/game/atari-breakout)
- Space Invaders/Galaga [demo 0](https://www.crazygames.com/game/atari-breakout)

This project will be completed in phases. The first phase will be to work on this document. Use markdown formatting. For more markdown help [click here](https://github.com/adam-p/markdown-here/wiki/Markdown-Cheatsheet) or [here](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax)


---

## Phase 0: Selection, Analysis & Plan

#### Selected Project: Space Invaders

### Necessary Features
What are the core features that your program should have? These should be things that __must__ be implemented in order to make the program useable/playable, not extra features that could be added to make the program more interesting/fun.

Shooting enemies
Enemies dying
Enemies moving
A friendly ship/playable ship
Some kind of reset
Score
Lives

### Extra Features
What are some features that are not essential to the program, but you would like to see (provided you have time after completing the necessary features. Theses can be customizations that are not part of the core requirements.

Enemy types
Obstacles

### Array Usage
How will you be using arrays in this project?

**1D Array:**
- 

**ArrayList:**
- 

**2D Array:**
- Array of enemies (objects) 
- Array of the environment

### Controls
How will your program be controlled? List all keyboard commands and mouse interactions.

Keyboard Commands:
- R for reset
- A for left
- D for right

Mouse Control:
- Mouse movement: None
- Mouse pressed: M1 is shoot


### Classes
What classes will you be creating for this project? Include the instance variables and methods that you believe you will need. You will be required to create at least 2 different classes. If you are going to use classes similar to those we've made for previous assignments, you will have to add new features to them.

SpaceInvaders (top level/driver)

Army
- Instance variables:
  - Size
- METHODS
  - Move left and right
  - 

Alien 
- Instance variables:
    - Enemy type (maybe)
    - Health
- METHODS
    - Shoot

Projectile
- Instance variables:
    - Position

Ship
- Instance variables:
    - Lives
    - position (x direction)
- Methods 
    - Shoot
    - move (x direction)
Space 
- Instance Variables:
    - coordinates
- methods
    - display