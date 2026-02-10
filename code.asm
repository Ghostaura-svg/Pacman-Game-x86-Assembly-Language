include \irvine\Irvine32.inc
INCLUDELIB \irvine\Irvine32.lib

; ==================== DATA SECTION ====================
.data
    ; Game title and messages
    names BYTE "DEVELOPED BY : ABDUL REHMAN & MEHROZ ALI KHAN",0
    gameOverMsg BYTE  "#######  ###### ###    ### ######        #####  #       # ###### ###### ",0
    gameOverMsg2 BYTE "##       ##  ## ## #  # ## ##           ##   ## ##     ## ##     ##  ## ",0
    gameOverMsg3 BYTE "##  ###  ###### ##  ##  ## ##### ====== ##   ##  ##   ##  #####  ###### ",0
    gameOverMsg4 BYTE "##   ##  ##  ## ##      ## ##           ##   ##   ## ##   ##     ## ##  ",0
    gameOverMsg5 BYTE "######## ##  ## ##      ## ######        #####     ###    ###### ##  ## ",0
    
    winMsg BYTE  "##    ##  ####  ##   ##         ##       ## ##  ###     ##  ",0
    winMsg2 BYTE "##    ## ##  ## ##   ##         ##       ## ##  ## ##   ##  ",0
    winMsg3 BYTE "######## ##  ## ##   ## ======= ##  ###  ## ##  ##  ##  ##  ",0
    winMsg4 BYTE "   ##    ##  ## ##   ##         ## ## ## ## ##  ##   ## ##  ",0
    winMsg5 BYTE "   ##     ####  #######         ####   #### ##  ##    ####  ",0
    pressKeyMsg BYTE "Press any key to continue...",0
    scoreStr BYTE "Score: ",0
    livesStr BYTE "Lives: ",0
    startMsg BYTE "Press any arrow key to start!",0
    startMsg2 BYTE "PAC-MAN is waiting for your command!",0
    
    ; Main menu
    menuTitle BYTE "=== PAC-MAN MAIN MENU ===",0
    menu1 BYTE "1. Start New Game",0
    menu2 BYTE "2. Instructions",0
    menu3 BYTE "3. High Scores",0
    menu4 BYTE "4. Exit",0
    menuPrompt BYTE "Enter your choice (1-4): ",0
    
    ; Instructions
    instrTitle BYTE "=== GAME CONTROLS ===",0
    instr1 BYTE " UP ARROW    : Move Up",0
    instr2 BYTE " DOWN ARROW  : Move Down",0
    instr3 BYTE " LEFT ARROW  : Move Left",0
    instr4 BYTE " RIGHT ARROW : Move Right",0
    
    ; Maze layout (31 rows x 28 columns)
    MAZE_WIDTH = 56
    MAZE_HEIGHT = 31
    
    ; Maze definition - fixed to original 28x31 dimensions
    maze BYTE "########################################################"
         BYTE "#............##............##............##............#"
         BYTE "#.####.#####.##.#####.####.##.####.#####.##.#####.####.#"
         BYTE "#o####.#####.##.#####.####o..o####.#####.##.#####.####o#"
         BYTE "#.####.#####.##.#####.####.##.####.#####.##.#####.####.#"
         BYTE "#......................................................#"
         BYTE "#.####.##.########.##.####.##.####.##.########.##.####.#"
         BYTE "#.####.##.########.##.####.##.####.##.########.##.####.#"
         BYTE "#......##....##....##......oo......##....##....##......#"
         BYTE "#..###.##### ## #####.###..##..###.##### ## #####.###..#"
         BYTE "#..###.##### ## #####.###..##..###.##### ## #####.###..#"
         BYTE "#..###.##          ##.###..##..###.##          ##.###..#"
         BYTE "#..###.##  #    #  ##.###..##..###.##  #    #  ##.###..#"
         BYTE "#..###.##  #    #  ##.###..##..###.##  #    #  ##.###..#"
         BYTE "#..###.              ..............              .###..#"
         BYTE "#..###.##  #    #  ##.###..##..###.##  #    #  ##.###..#"
         BYTE "#..###.##  #    #  ##.###..##..###.##  #    #  ##.###..#"
         BYTE "#..###.##          ##.###..##..###.##          ##.###..#"
         BYTE "#..###.##### ## #####.###..##..###.##### ## #####.###..#"
         BYTE "#..###.##### ## #####.###..##..###.##### ## #####.###..#"
         BYTE "#............##............##............##............#"
         BYTE "#.####.#####.##.#####.###..##.####.#####.##.#####.###..#"
         BYTE "#.####.#####.##.#####.###..##.####.#####.##.#####.###..#"
         BYTE "#o..##.......  .......##..o##o..##.......  .......##..o#"
         BYTE "###.##.##.########.##.##.######.##.##.########.##.##.###"
         BYTE "###.##.##.########.##.##.######.##.##.########.##.##.###"
         BYTE "#......##....##....##......oo......##....##....##......#"
         BYTE "#.##########.##.##########.##.##########.##.##########.#"
         BYTE "#.##########.##.##########.##.##########.##.##########.#"
         BYTE "#..........................##..........................#"
         BYTE "########################################################"
    
    ; Original maze backup for reset - fixed to 28x31
    originalMaze  BYTE "########################################################"
         BYTE "#............##............##............##............#"
         BYTE "#.####.#####.##.#####.####.##.####.#####.##.#####.####.#"
         BYTE "#o####.#####.##.#####.####o..o####.#####.##.#####.####o#"
         BYTE "#.####.#####.##.#####.####.##.####.#####.##.#####.####.#"
         BYTE "#......................................................#"
         BYTE "#.####.##.########.##.####.##.####.##.########.##.####.#"
         BYTE "#.####.##.########.##.####.##.####.##.########.##.####.#"
         BYTE "#......##....##....##......oo......##....##....##......#"
         BYTE "#..###.##### ## #####.###..##..###.##### ## #####.###..#"
         BYTE "#..###.##### ## #####.###..##..###.##### ## #####.###..#"
         BYTE "#..###.##          ##.###..##..###.##          ##.###..#"
         BYTE "#..###.##  #    #  ##.###..##..###.##  #    #  ##.###..#"
         BYTE "#..###.##  #    #  ##.###..##..###.##  #    #  ##.###..#"
         BYTE "#..###.              ..............              .###..#"
         BYTE "#..###.##  #    #  ##.###..##..###.##  #    #  ##.###..#"
         BYTE "#..###.##  #    #  ##.###..##..###.##  #    #  ##.###..#"
         BYTE "#..###.##          ##.###..##..###.##          ##.###..#"
         BYTE "#..###.##### ## #####.###..##..###.##### ## #####.###..#"
         BYTE "#..###.##### ## #####.###..##..###.##### ## #####.###..#"
         BYTE "#............##............##............##............#"
         BYTE "#.####.#####.##.#####.###..##.####.#####.##.#####.###..#"
         BYTE "#.####.#####.##.#####.###..##.####.#####.##.#####.###..#"
         BYTE "#o..##.......  .......##..o##o..##.......  .......##..o#"
         BYTE "###.##.##.########.##.##.######.##.##.########.##.##.###"
         BYTE "###.##.##.########.##.##.######.##.##.########.##.##.###"
         BYTE "#......##....##....##......oo......##....##....##......#"
         BYTE "#.##########.##.##########.##.##########.##.##########.#"
         BYTE "#.##########.##.##########.##.##########.##.##########.#"
         BYTE "#..........................##..........................#"
         BYTE "########################################################"
    ; Game variables
    score DWORD 0
    lives BYTE 3
    gameActive BYTE 1
    dotsRemaining DWORD 0
    totalDots DWORD 0
    playerVisible BYTE 0  ; 0 = hidden, 1 = visible
    
    ; Player information
    playerX BYTE 14      
    playerY BYTE 23      
    playerChar BYTE 'c'
    currentDirection BYTE 0  ; 0=none, 1=up, 2=down, 3=left, 4=right
    
    ; Ghost information (ONLY 2 GHOSTS NOW)
    NUM_GHOSTS = 2
    ghostX BYTE 13, 15           ; 2 ghosts
    ghostY BYTE 14, 14           ; Starting in ghost house
    ghostChar BYTE 'M'
    ghostMoveCounter BYTE 0
    ghostMoveDelay BYTE 1
    
    ; High score
    highScore DWORD 0
    
    ; Temporary variables
    inputChar BYTE ?
    tempX BYTE ?
    tempY BYTE ?
    oldPlayerX BYTE ?
    oldPlayerY BYTE ?
    moveCounter BYTE 0
    
    ; Colors (Irvine32 color constants)
    wallColor = cyan + (black * 16)
    playerColor = yellow + (black * 16)
    ghostColor = lightRed + (black * 16)
    dotColor = white + (black * 16)
    powerPelletColor = lightMagenta + (black * 16)
    textColor = white + (black * 16)
    
    ; String for formatting
    dashLine BYTE "---------------------------------------------",0
    dashL BYTE "-----------------------------------------------------------------------",0
    pacmanArt   BYTE "  ____    _    ____     __  __    _    _   _ ",0
    pacmanArt2  BYTE " |  _ \  / \  / ___|   |  \/  |  / \  | \ | |",0
    pacmanArt3  BYTE " | |_) |/ _ \| |  _    | |\/| | / _ \ |  \| |",0
    pacmanArt4  BYTE " |  __// ___ \ |_| |   | |  | |/ ___ \| |\  |",0
    pacmanArt5  BYTE " |_|  /_/   \_\____|   |_|  |_/_/   \_\_| \_|",0

; ==================== CODE SECTION ====================
.code

; ==================== MAIN PROCEDURE ====================
main PROC
    call Randomize
    
StartProgram:
    call DisplayMainMenu
    
    cmp eax, 4
    je ExitProgram
    
    cmp eax, 1
    je StartNewGame
    
    cmp eax, 2
    je ShowInstructions
    
    cmp eax, 3
    je ShowHighScores
    
    jmp StartProgram
    
StartNewGame:
    call InitializeGame
    call RunGame
    jmp StartProgram
    
ShowInstructions:
    call DisplayInstructions
    jmp StartProgram
    
ShowHighScores:
    call DisplayHighScores
    jmp StartProgram
    
ExitProgram:
    exit
main ENDP

;  DISPLAY MAIN MENU
DisplayMainMenu PROC
    call Clrscr
    
    mov eax, textColor
    call SetTextColor
    
    mov dl, 45
    mov dh, 2
    call Gotoxy
    mov edx, OFFSET pacmanArt
    call WriteString
    
    mov dl, 45
    mov dh, 3
    call Gotoxy
    mov edx, OFFSET pacmanArt2
    call WriteString
    
    mov dl, 45
    mov dh, 4
    call Gotoxy
    mov edx, OFFSET pacmanArt3
    call WriteString
    
    mov dl, 45
    mov dh, 5
    call Gotoxy
    mov edx, OFFSET pacmanArt4
    call WriteString
    
    mov dl, 45
    mov dh, 6
    call Gotoxy
    mov edx, OFFSET pacmanArt5
    call WriteString
    
    mov dl, 45
    mov dh, 9
    call Gotoxy
    mov edx, OFFSET names
    call WriteString
    
    mov dl, 45
    mov dh, 10
    call Gotoxy
    mov edx, OFFSET dashLine
    call WriteString
    
    mov dh, 11
    mov dl, 55
    call Gotoxy
    mov edx, OFFSET menu1
    call WriteString
    
    mov dh, 13
    mov dl, 55
    call Gotoxy
    mov edx, OFFSET menu2
    call WriteString
    
    mov dh, 15
    mov dl, 55
    call Gotoxy
    mov edx, OFFSET menu3
    call WriteString
    
    mov dh, 17
    mov dl, 55
    call Gotoxy
    mov edx, OFFSET menu4
    call WriteString
    
    mov dh, 18
    mov dl, 45
    call Gotoxy
    mov edx, OFFSET dashLine
    call WriteString
    
    mov dh, 19
    mov dl, 45
    call Gotoxy
    mov edx, OFFSET menuPrompt
    call WriteString
    
    call ReadInt
    ret
DisplayMainMenu ENDP

;  INITIALIZE GAME 
InitializeGame PROC
    mov score, 0
    mov lives, 3
    mov gameActive, 1
    mov currentDirection, 0
    mov moveCounter, 0
    mov ghostMoveCounter, 0
    mov playerVisible, 0  ; Player starts hidden
    
    mov playerX, 14
    mov playerY, 23
    
    ; Reset 2 ghost positions
    mov ghostX[0], 13
    mov ghostY[0], 14
    mov ghostX[1], 15
    mov ghostY[1], 14
    
    ; Restore original maze
    mov esi, OFFSET originalMaze
    mov edi, OFFSET maze
    mov ecx, MAZE_WIDTH * MAZE_HEIGHT
    rep movsb
    
    ; Count total dots
    mov totalDots, 0
    mov ecx, MAZE_WIDTH * MAZE_HEIGHT
    mov esi, OFFSET maze
    
CountDotsLoop:
    mov al, [esi]
    cmp al, '.'
    je IsDot
    cmp al, 'o'
    je IsDot
    jmp NotADot
IsDot:
    inc totalDots
NotADot:
    inc esi
    loop CountDotsLoop
    
    mov eax, totalDots
    mov dotsRemaining, eax
    
    ret
InitializeGame ENDP

; RUN GAME
RunGame PROC
    call Clrscr
    call DrawMaze
    call DrawGameInfo
    
    ; Display start message
    mov dl, 5
    mov dh, MAZE_HEIGHT + 3
    call Gotoxy
    mov edx, OFFSET startMsg
    call WriteString
    
    mov dl, 5
    mov dh, MAZE_HEIGHT + 4
    call Gotoxy
    mov edx, OFFSET startMsg2
    call WriteString
    
GameLoop:
    cmp gameActive, 0
    je GameEnded
    
    cmp dotsRemaining, 0
    je GameWon
    
    call ProcessInput
    call MovePlayer
    
    inc moveCounter
    
    ; Update ghosts with DELAY (slower movement)
    inc ghostMoveCounter
    mov al, ghostMoveCounter
    cmp al, ghostMoveDelay
    jl SkipGhostUpdate

    mov ghostMoveCounter, 0
    call UpdateGhosts
    
SkipGhostUpdate:
    call CheckCollisions
    call DrawGameInfo
    
    ; Clear start message after player starts moving
    cmp playerVisible, 1
    jne NoClearStartMsg
    
    mov eax, black + (black * 16)
    call SetTextColor
    mov dl, 5
    mov dh, MAZE_HEIGHT + 3
    call Gotoxy
    mov ecx, 40
ClearStartLoop1:
    mov al, ' '
    call WriteChar
    loop ClearStartLoop1
    
    mov dl, 5
    mov dh, MAZE_HEIGHT + 4
    call Gotoxy
    mov ecx, 40
ClearStartLoop2:
    mov al, ' '
    call WriteChar
    loop ClearStartLoop2
    
    mov eax, textColor
    call SetTextColor
    
NoClearStartMsg:
    
    mov eax, 80
    call Delay
    
    jmp GameLoop
    
GameWon:
    call DisplayWinScreen
    ret
    
GameEnded:
    call DisplayGameOver
    ret
RunGame ENDP

;  DRAW MAZE
DrawMaze PROC
    push ebp
    mov ebp, esp
    
    mov esi, OFFSET maze
    mov dh, 0
    
RowLoop:
    mov dl, 0
    
ColLoop:
    push edx
    call Gotoxy
    pop edx
    
    mov al, [esi]
    
    cmp al, '#'
    je DrawWall
    cmp al, '.'
    je DrawDot
    cmp al, 'o'
    je DrawPowerPellet
    cmp al, ' '
    je DrawEmpty
    
    jmp NextPosition
    
DrawWall:
    push eax
    mov eax, wallColor
    call SetTextColor
    mov al, 219
    call WriteChar
    pop eax
    jmp NextPosition
    
DrawDot:
    push eax
    mov eax, dotColor
    call SetTextColor
    mov al, '.'
    call WriteChar
    pop eax
    jmp NextPosition
    
DrawPowerPellet:
    push eax
    mov eax, powerPelletColor
    call SetTextColor
    mov al, 'o'
    call WriteChar
    pop eax
    jmp NextPosition
    
DrawEmpty:
    push eax
    mov eax, black + (black * 16)
    call SetTextColor
    mov al, ' '
    call WriteChar
    pop eax
    
NextPosition:
    inc esi
    inc dl
    cmp dl, MAZE_WIDTH
    jl ColLoop
    
    inc dh
    cmp dh, MAZE_HEIGHT
    jl RowLoop
    
    pop ebp
    ret
DrawMaze ENDP

; ERASE PLAYER 
ErasePlayer PROC
    push eax
    push edx
    push ebx
    push esi
    
    cmp playerVisible, 0    ; Check if player is visible
    je EraseDone            ; Skip erasing if already hidden
    
    movzx eax, oldPlayerY
    mov ebx, MAZE_WIDTH
    mul ebx
    movzx ebx, oldPlayerX
    add eax, ebx
    
    mov esi, OFFSET maze
    add esi, eax
    mov al, [esi]
    
    movzx edx, oldPlayerX
    mov dl, dl
    movzx eax, oldPlayerY
    mov dh, al
    call Gotoxy
    
    cmp BYTE PTR [esi], '#'
    je EraseWall
    cmp BYTE PTR [esi], '.'
    je EraseDot
    cmp BYTE PTR [esi], 'o'
    je ErasePowerPellet
    
    mov eax, black + (black * 16)
    call SetTextColor
    mov al, ' '
    call WriteChar
    jmp EraseDone
    
EraseWall:
    mov eax, wallColor
    call SetTextColor
    mov al, 219
    call WriteChar
    jmp EraseDone
    
EraseDot:
    mov eax, dotColor
    call SetTextColor
    mov al, '.'
    call WriteChar
    jmp EraseDone
    
ErasePowerPellet:
    mov eax, powerPelletColor
    call SetTextColor
    mov al, 'o'
    call WriteChar
    
EraseDone:
    pop esi
    pop ebx
    pop edx
    pop eax
    ret
ErasePlayer ENDP

; ==================== DRAW PLAYER ====================
DrawPlayer PROC
    push eax
    push edx
    
    cmp playerVisible, 0    ; Check if player should be visible
    je SkipDrawing          ; Skip drawing if hidden
    
    mov eax, playerColor
    call SetTextColor
    movzx edx, playerX
    mov dl, dl
    movzx eax, playerY
    mov dh, al
    call Gotoxy
    mov al, playerChar
    call WriteChar
    
SkipDrawing:                ; Label for skipping drawing
    pop edx
    pop eax
    ret
DrawPlayer ENDP

; ==================== ERASE GHOST ====================
EraseGhost PROC
    push eax
    push edx
    push ebx
    
    movzx eax, ghostY[esi]
    mov ebx, MAZE_WIDTH
    mul ebx
    movzx ebx, ghostX[esi]
    add eax, ebx
    
    push esi
    mov esi, OFFSET maze
    add esi, eax
    mov bl, [esi]
    pop esi
    
    movzx edx, ghostX[esi]
    mov dl, dl
    movzx eax, ghostY[esi]
    mov dh, al
    call Gotoxy
    
    cmp bl, '.'
    je EraseGhostDot
    cmp bl, 'o'
    je EraseGhostPower
    
    mov eax, black + (black * 16)
    call SetTextColor
    mov al, ' '
    call WriteChar
    jmp EraseGhostDone
    
EraseGhostDot:
    mov eax, dotColor
    call SetTextColor
    mov al, '.'
    call WriteChar
    jmp EraseGhostDone
    
EraseGhostPower:
    mov eax, powerPelletColor
    call SetTextColor
    mov al, 'o'
    call WriteChar
    
EraseGhostDone:
    pop ebx
    pop edx
    pop eax
    ret
EraseGhost ENDP

; ==================== DRAW GHOSTS ====================
DrawGhosts PROC
    push eax
    push edx
    push esi
    
    mov eax, ghostColor
    call SetTextColor
    
    ; Draw ghost 1
    movzx edx, ghostX[0]
    mov dl, dl
    movzx eax, ghostY[0]
    mov dh, al
    call Gotoxy
    mov al, ghostChar
    call WriteChar
    
    ; Draw ghost 2
    movzx edx, ghostX[1]
    mov dl, dl
    movzx eax, ghostY[1]
    mov dh, al
    call Gotoxy
    mov al, ghostChar
    call WriteChar
    
    pop esi
    pop edx
    pop eax
    ret
DrawGhosts ENDP

; ==================== DRAW GAME INFO ====================
DrawGameInfo PROC
    push eax
    push edx
    
    mov eax, textColor
    call SetTextColor
    
    mov dl, 0
    mov dh, MAZE_HEIGHT + 1
    call Gotoxy
    mov edx, OFFSET scoreStr
    call WriteString
    mov eax, score
    call WriteDec
    
    mov dl, 20
    mov dh, MAZE_HEIGHT + 1
    call Gotoxy
    mov edx, OFFSET livesStr
    call WriteString
    movzx eax, lives
    call WriteDec
    
    pop edx
    pop eax
    ret
DrawGameInfo ENDP

; ==================== PROCESS INPUT ====================
ProcessInput PROC
    push eax
    push ebx
    
    call ReadKey
    jz NoInput
    
    cmp dx, 0
    jne ExtendedKey
    
    
    jmp NoInput
    
ExtendedKey:
    cmp ah, 48h  ; Up arrow
    je SetMoveUp
    cmp ah, 50h  ; Down arrow
    je SetMoveDown
    cmp ah, 4Bh  ; Left arrow
    je SetMoveLeft
    cmp ah, 4Dh  ; Right arrow
    je SetMoveRight
    jmp NoInput
    
SetMoveUp:
    mov playerVisible, 1    ; Make player visible when arrow key is pressed
    mov currentDirection, 1
    jmp NoInput
    
SetMoveDown:
    mov playerVisible, 1    ; Make player visible when arrow key is pressed
    mov currentDirection, 2
    jmp NoInput
    
SetMoveLeft:
    mov playerVisible, 1    ; Make player visible when arrow key is pressed
    mov currentDirection, 3
    jmp NoInput
    
SetMoveRight:
    mov playerVisible, 1    ; Make player visible when arrow key is pressed
    mov currentDirection, 4
    jmp NoInput
    
NoInput:
    pop ebx
    pop eax
    ret
    
ExitGame:
    mov gameActive, 0
    pop ebx
    pop eax
    ret
ProcessInput ENDP

; ==================== MOVE PLAYER ====================
MovePlayer PROC
    push eax
    push ebx
    
    cmp currentDirection, 0
    je NoMovement
    
    mov al, playerX
    mov oldPlayerX, al
    mov al, playerY
    mov oldPlayerY, al
    
    movzx eax, playerX
    mov tempX, al
    movzx eax, playerY
    mov tempY, al
    
    cmp currentDirection, 1
    je MoveUpDir
    cmp currentDirection, 2
    je MoveDownDir
    cmp currentDirection, 3
    je MoveLeftDir
    cmp currentDirection, 4
    je MoveRightDir
    jmp NoMovement
    
MoveUpDir:
    dec tempY
    jmp CheckMove
    
MoveDownDir:
    inc tempY
    jmp CheckMove
    
MoveLeftDir:
    dec tempX
    jmp CheckMove
    
MoveRightDir:
    inc tempX
    
CheckMove:
    call CheckValidMove
    cmp eax, 1
    jne NoMovement
    
    cmp playerVisible, 1    ; Only erase if player was visible
    jne SkipErase           ; Skip erasing if player was hidden
    call ErasePlayer
    
SkipErase:                  ; Label for skipping erase
    mov al, tempX
    mov playerX, al
    mov al, tempY
    mov playerY, al
    
    call CheckDotCollected
    call DrawPlayer
    
NoMovement:
    pop ebx
    pop eax
    ret
MovePlayer ENDP

; ==================== CHECK VALID MOVE ====================
CheckValidMove PROC
    push ebx
    push esi
    
    cmp tempX, 0
    jl InvalidMove
    cmp tempX, MAZE_WIDTH - 1
    jg InvalidMove
    cmp tempY, 0
    jl InvalidMove
    cmp tempY, MAZE_HEIGHT - 1
    jg InvalidMove
    
    movzx eax, tempY
    mov ebx, MAZE_WIDTH
    mul ebx
    movzx ebx, tempX
    add eax, ebx
    
    mov esi, OFFSET maze
    add esi, eax
    mov al, [esi]
    cmp al, '#'
    je InvalidMove
    
ValidMove:
    mov eax, 1
    pop esi
    pop ebx
    ret
    
InvalidMove:
    mov eax, 0
    pop esi
    pop ebx
    ret
CheckValidMove ENDP

; ==================== CHECK DOT COLLECTED ====================
CheckDotCollected PROC
    push ebx
    push esi
    
    movzx eax, playerY
    mov ebx, MAZE_WIDTH
    mul ebx
    movzx ebx, playerX
    add eax, ebx
    
    mov esi, OFFSET maze
    add esi, eax
    
    cmp BYTE PTR [esi], '.'
    je CollectNormalDot
    
    cmp BYTE PTR [esi], 'o'
    je CollectPowerPellet
    
    jmp NoDot
    
CollectNormalDot:
    mov BYTE PTR [esi], ' '
    add score, 10
    dec dotsRemaining
    jmp NoDot
    
CollectPowerPellet:
    mov BYTE PTR [esi], ' '
    add score, 50
    dec dotsRemaining
    
NoDot:
    pop esi
    pop ebx
    ret
CheckDotCollected ENDP

; ==================== UPDATE GHOSTS (CHASING AI) ====================
UpdateGhosts PROC
    push eax
    push ebx
    push ecx
    push esi
    
    ; Don't chase if player is invisible
    cmp playerVisible, 0
    je MoveGhostsRandomly  ; If player invisible, ghosts move randomly
    
    ; Update both ghosts (chasing behavior when player is visible)
    mov ecx, NUM_GHOSTS
    mov esi, 0
    
GhostLoop:
    push ecx
    
    call EraseGhost
    
    ; Get current ghost position
    mov bl, ghostX[esi]
    mov tempX, bl
    mov bl, ghostY[esi]
    mov tempY, bl
    
    ; CHASING AI: Compare X positions
    movzx eax, playerX
    movzx ebx, tempX
    cmp eax, ebx
    jl XLeft
    jg XRight
    jmp XSame
    
XLeft:
    dec tempX
    jmp CheckGhostMove
    
XRight:
    inc tempX
    jmp CheckGhostMove
    
XSame:
    ; Same X, check Y
    movzx eax, playerY
    movzx ebx, tempY
    cmp eax, ebx
    jl YUp
    jg YDown
    jmp YSame
    
YUp:
    dec tempY
    jmp CheckGhostMove
    
YDown:
    inc tempY
    jmp CheckGhostMove
    
YSame:
    ; Random move
    mov eax, 4
    call RandomRange
    cmp eax, 0
    je RUp
    cmp eax, 1
    je RDown
    cmp eax, 2
    je RLeft
    jmp RRight
    
RRight:
    inc tempX
    jmp CheckGhostMove
    
RLeft:
    dec tempX
    jmp CheckGhostMove
    
RUp:
    dec tempY
    jmp CheckGhostMove
    
RDown:
    inc tempY
    
CheckGhostMove:
    call CheckValidMove
    cmp eax, 1
    jne TryAlternateMove
    
    ; Valid move - update ghost position
    mov al, tempX
    mov ghostX[esi], al
    mov al, tempY
    mov ghostY[esi], al
    jmp GhostMoveComplete
    
TryAlternateMove:
    ; If primary direction blocked, try alternate direction
    mov bl, ghostX[esi]
    mov tempX, bl
    mov bl, ghostY[esi]
    mov tempY, bl
    
    ; Try a random direction as backup
    mov eax, 4
    call RandomRange
    cmp eax, 0
    je TryUp
    cmp eax, 1
    je TryDown
    cmp eax, 2
    je TryLeft
    jmp TryRight
    
TryRight:
    inc tempX
    jmp CheckAltMove
TryUp:
    dec tempY
    jmp CheckAltMove
TryDown:
    inc tempY
    jmp CheckAltMove
TryLeft:
    dec tempX
    
CheckAltMove:
    call CheckValidMove
    cmp eax, 1
    jne GhostNoMove
    
    mov al, tempX
    mov ghostX[esi], al
    mov al, tempY
    mov ghostY[esi], al
    jmp GhostMoveComplete
    
GhostNoMove:
    ; If no move possible, restore original position
    mov bl, ghostX[esi]
    mov tempX, bl
    mov bl, ghostY[esi]
    mov tempY, bl
    jmp GhostMoveComplete
    
MoveGhostsRandomly:         ; Random movement when player is invisible
    mov ecx, NUM_GHOSTS
    mov esi, 0
    
RandomGhostLoop:
    push ecx
    
    call EraseGhost
    
    ; Get current ghost position
    mov bl, ghostX[esi]
    mov tempX, bl
    mov bl, ghostY[esi]
    mov tempY, bl
    
    ; Random direction
    mov eax, 4
    call RandomRange
    cmp eax, 0
    je RandomUp
    cmp eax, 1
    je RandomDown
    cmp eax, 2
    je RandomLeft
    ; else RandomRight
    
RandomRight:
    inc tempX
    jmp CheckRandomMove
RandomLeft:
    dec tempX
    jmp CheckRandomMove
RandomUp:
    dec tempY
    jmp CheckRandomMove
RandomDown:
    inc tempY
    
CheckRandomMove:
    call CheckValidMove
    cmp eax, 1
    jne TryRandomAlt
    
    ; Valid move - update ghost position
    mov al, tempX
    mov ghostX[esi], al
    mov al, tempY
    mov ghostY[esi], al
    jmp RandomMoveComplete
    
TryRandomAlt:
    ; If random direction blocked, try another random direction
    mov bl, ghostX[esi]
    mov tempX, bl
    mov bl, ghostY[esi]
    mov tempY, bl
    
    ; Try another random direction
    mov eax, 4
    call RandomRange
    cmp eax, 0
    je RandomAltUp
    cmp eax, 1
    je RandomAltDown
    cmp eax, 2
    je RandomAltLeft
    jmp RandomAltRight
    
RandomAltRight:
    inc tempX
    jmp CheckRandomAlt
RandomAltLeft:
    dec tempX
    jmp CheckRandomAlt
RandomAltUp:
    dec tempY
    jmp CheckRandomAlt
RandomAltDown:
    inc tempY
    
CheckRandomAlt:
    call CheckValidMove
    cmp eax, 1
    jne RandomNoMove
    
    mov al, tempX
    mov ghostX[esi], al
    mov al, tempY
    mov ghostY[esi], al
    jmp RandomMoveComplete
    
RandomNoMove:
    ; If no move possible, restore original position
    mov bl, ghostX[esi]
    mov tempX, bl
    mov bl, ghostY[esi]
    mov tempY, bl
    
RandomMoveComplete:
    inc esi
    pop ecx
    dec ecx
    jnz RandomGhostLoop
    
    call DrawGhosts
    pop esi
    pop ecx
    pop ebx
    pop eax
    ret
    
GhostMoveComplete:
    inc esi
    pop ecx
    dec ecx
    jnz GhostLoop
    
    call DrawGhosts
    
    pop esi
    pop ecx
    pop ebx
    pop eax
    ret
UpdateGhosts ENDP

; ==================== CHECK COLLISIONS ====================
CheckCollisions PROC
    push eax
    push ecx
    push esi
    
    cmp playerVisible, 0    ; Don't check collisions if player is hidden
    je NoCollisionCheck
    
    mov ecx, NUM_GHOSTS
    mov esi, 0
    
CheckEachGhost:
    mov al, ghostX[esi]
    cmp al, playerX
    jne NextGhost
    mov al, ghostY[esi]
    cmp al, playerY
    jne NextGhost
    
    ; Collision detected!
    dec lives
    cmp lives, 0
    jle PlayerDead
    
    call ErasePlayer        ; Erase player from current position
    
    ; Reset player to starting position
    mov playerX, 14
    mov playerY, 23
    mov currentDirection, 0
    mov playerVisible, 0    ; Hide player after losing a life
    
    ; Don't call DrawPlayer here - player stays hidden until arrow key is pressed
    
    mov eax, 1000
    call Delay
    
    pop esi
    pop ecx
    pop eax
    ret
    
NextGhost:
    inc esi
    loop CheckEachGhost
    
NoCollisionCheck:           ; Label for when player is hidden
    pop esi
    pop ecx
    pop eax
    ret
    
PlayerDead:
    mov gameActive, 0
    pop esi
    pop ecx
    pop eax
    ret
CheckCollisions ENDP

; ==================== DISPLAY WIN SCREEN ====================
DisplayWinScreen PROC
    call Clrscr
    mov eax, textColor
    call SetTextColor
    
    ; Display WIN design
    mov dl, 15
    mov dh, 8
    call Gotoxy
    mov edx, OFFSET winMsg
    call WriteString
    
    mov dl, 15
    mov dh, 9
    call Gotoxy
    mov edx, OFFSET winMsg2
    call WriteString
    
    mov dl, 15
    mov dh, 10
    call Gotoxy
    mov edx, OFFSET winMsg3
    call WriteString
    
    mov dl, 15
    mov dh, 11
    call Gotoxy
    mov edx, OFFSET winMsg4
    call WriteString
    
    mov dl, 15
    mov dh, 12
    call Gotoxy
    mov edx, OFFSET winMsg5
    call WriteString
    
    mov dl, 15
    mov dh, 14
    call Gotoxy
    mov edx, OFFSET dashLine
    call WriteString
    
    mov dl, 15
    mov dh, 16
    call Gotoxy
    mov edx, OFFSET scoreStr
    call WriteString
    mov eax, score
    call WriteDec
    
    call UpdateHighScore
    
    mov dl, 15
    mov dh, 18
    call Gotoxy
    mov edx, OFFSET scoreStr
    call WriteString
    mov edx, OFFSET scoreStr
    call WriteString
    mov edx, OFFSET scoreStr
    call WriteString
    mov eax, highScore
    call WriteDec
    
    mov dl, 15
    mov dh, 20
    call Gotoxy
    mov edx, OFFSET pressKeyMsg
    call WriteString
    
    call ReadChar
    ret
DisplayWinScreen ENDP

; ==================== DISPLAY GAME OVER ====================
DisplayGameOver PROC
    call Clrscr
    mov eax, textColor
    call SetTextColor
    
    ; Display GAME OVER design
    mov dl, 30
    mov dh, 8
    call Gotoxy
    mov edx, OFFSET gameOverMsg
    call WriteString
    
    mov dl, 30
    mov dh, 9
    call Gotoxy
    mov edx, OFFSET gameOverMsg2
    call WriteString
    
    mov dl, 30
    mov dh, 10
    call Gotoxy
    mov edx, OFFSET gameOverMsg3
    call WriteString
    
    mov dl, 30
    mov dh, 11
    call Gotoxy
    mov edx, OFFSET gameOverMsg4
    call WriteString
    
    mov dl, 30
    mov dh, 12
    call Gotoxy
    mov edx, OFFSET gameOverMsg5
    call WriteString
    
    mov dl, 30
    mov dh, 14
    call Gotoxy
    mov edx, OFFSET dashL
    call WriteString
    
    mov dl, 30
    mov dh, 16
    call Gotoxy
    mov edx, OFFSET scoreStr
    call WriteString
    mov eax, score
    call WriteDec
    
    call UpdateHighScore
    
    mov dl, 30
    mov dh, 18
    call Gotoxy
    mov edx, OFFSET scoreStr
    call WriteString
    mov eax, highScore
    call WriteDec
    
    mov dl, 30
    mov dh, 20
    call Gotoxy
    mov edx, OFFSET pressKeyMsg
    call WriteString
    
    call ReadChar
    ret
DisplayGameOver ENDP

; ==================== UPDATE HIGH SCORE ====================
UpdateHighScore PROC
    mov eax, score
    cmp eax, highScore
    jle NoNewHighScore
    
    mov highScore, eax
    
NoNewHighScore:
    ret
UpdateHighScore ENDP

; ==================== DISPLAY INSTRUCTIONS ====================
DisplayInstructions PROC
    call Clrscr
    mov eax, textColor
    call SetTextColor
    
    mov dl, 30
    mov dh, 3
    call Gotoxy
    mov edx, OFFSET instrTitle
    call WriteString
    
    mov dl, 25
    mov dh, 5
    call Gotoxy
    mov edx, OFFSET dashLine
    call WriteString
    
    mov dh, 8
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET instr1
    call WriteString
    
    mov dh, 9
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET instr2
    call WriteString
    
    mov dh, 10
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET instr3
    call WriteString
    
    mov dh, 11
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET instr4
    call WriteString
    
    mov dh, 16
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET dashLine
    call WriteString
    
    mov dh, 18
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET pressKeyMsg
    call WriteString
    
    call ReadChar
    ret
DisplayInstructions ENDP

; ==================== DISPLAY HIGH SCORES ====================
DisplayHighScores PROC
    call Clrscr
    mov eax, textColor
    call SetTextColor
    
    mov dl, 25
    mov dh, 10
    call Gotoxy
    mov edx, OFFSET scoreStr
    call WriteString
    mov eax, highScore
    call WriteDec
    
    mov dl, 25
    mov dh, 12
    call Gotoxy
    mov edx, OFFSET pressKeyMsg
    call WriteString
    
    call ReadChar
    ret
DisplayHighScores ENDP

END main