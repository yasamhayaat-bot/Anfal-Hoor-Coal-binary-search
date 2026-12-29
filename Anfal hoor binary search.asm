
; ============================================================
;          BINARY SEARCH MANAGEMENT SYSTEM
;          PROFESSIONAL EMU8086 PROJECT
; ============================================================
; Platform       : EMU8086
; Processor      : Intel 8086
; Interface      : Professional DOS Text GUI
; Sorting        : Bubble Sort
; Searching      : Binary Search
; Array Capacity : 20 Elements
; Number Range   : 0 - 65535
; ============================================================

.model small
.stack 100h

.data

; ============================================================
; VARIABLES
; ============================================================

arr             dw 20 dup(0)

n               dw 0
target          dw 0

low             dw 0
high            dw 0
mid             dw 0

position        dw 0
found           db 0

choice          db 0
badInput        db 0
digitCount      db 0

inputRemaining  dw 0
sortCount       dw 0

; ============================================================
; GUI MESSAGES
; ============================================================

welcomeMsg db 13,10
 db '====================================================',13,10
 db '|                                                  |',13,10
 db '|             BINARY SEARCH SYSTEM                 |',13,10
 db '|                                                  |',13,10
 db '|          MANAGEMENT AND SEARCH PROJECT           |',13,10
 db '|                                                  |',13,10
 db '====================================================',13,10
 db '|                                                  |',13,10
 db '|           8086 ASSEMBLY LANGUAGE                 |',13,10
 db '|                 EMU8086                          |',13,10
 db '|                                                  |',13,10
 db '====================================================',13,10
 db '|              UNIVERSITY PROJECT                  |',13,10
 db '|               COMPUTER SCIENCE                   |',13,10
 db '====================================================',13,10
 db 13,10
 db '             PRESS ENTER TO CONTINUE',13,10
 db '$'

menuMsg db 13,10
 db '====================================================',13,10
 db '|                 MAIN MENU                        |',13,10
 db '====================================================',13,10
 db '|                                                  |',13,10
 db '|     [1]  START NEW SEARCH                        |',13,10
 db '|                                                  |',13,10
 db '|     [2]  ABOUT PROJECT                           |',13,10
 db '|                                                  |',13,10
 db '|     [3]  EXIT SYSTEM                             |',13,10
 db '|                                                  |',13,10
 db '====================================================',13,10
 db 13,10
 db '       ENTER YOUR CHOICE: $'

aboutMsg db 13,10
 db '====================================================',13,10
 db '|                ABOUT PROJECT                     |',13,10
 db '====================================================',13,10
 db '|                                                  |',13,10
 db '|  PROJECT   : BINARY SEARCH SYSTEM                |',13,10
 db '|  LANGUAGE  : 8086 ASSEMBLY                       |',13,10
 db '|  PLATFORM  : EMU8086                             |',13,10
 db '|  SORTING   : BUBBLE SORT                         |',13,10
 db '|  SEARCHING : BINARY SEARCH                       |',13,10
 db '|  CAPACITY  : 20 ELEMENTS                         |',13,10
 db '|                                                  |',13,10
 db '====================================================',13,10
 db 13,10
 db '         PRESS ENTER TO RETURN TO MENU',13,10
 db '$'

inputHeader db 13,10
 db '====================================================',13,10
 db '|                  DATA INPUT                      |',13,10
 db '====================================================',13,10
 db '$'

enterN db 13,10
 db '  ENTER NUMBER OF ELEMENTS (1-20): $'

enterElement db 13,10
 db '  ENTER ELEMENT NUMBER $'

enterTarget db 13,10
 db '  ENTER TARGET VALUE: $'

invalidMsg db 13,10
 db '  [ERROR] INVALID INPUT! TRY AGAIN.',13,10
 db '$'

invalidNMsg db 13,10
 db '  [ERROR] ENTER A VALUE BETWEEN 1 AND 20.',13,10
 db '$'

sortingMsg db 13,10
 db '  [SYSTEM] SORTING ARRAY IN ASCENDING ORDER...',13,10
 db '$'

sortedHeader db 13,10
 db '====================================================',13,10
 db '|                 SORTED ARRAY                     |',13,10
 db '====================================================',13,10
 db 13,10
 db '  ARRAY ELEMENTS: $'

searchHeader db 13,10
 db '====================================================',13,10
 db '|              SEARCH EXECUTION                    |',13,10
 db '====================================================',13,10
 db '$'

iterationMsg db 13,10
 db '  ----------------------------------------------',13,10
 db '  SEARCH ITERATION',13,10
 db '  ----------------------------------------------',13,10
 db '$'

lowMsg db '  LOW          : $'
midMsg db 13,10,'  MID          : $'
highMsg db 13,10,'  HIGH         : $'
valueMsg db 13,10,'  MIDDLE VALUE : $'

foundMsg db 13,10
 db '====================================================',13,10
 db '|                  SEARCH RESULT                   |',13,10
 db '====================================================',13,10
 db '|                                                  |',13,10
 db '|               ELEMENT FOUND!                     |',13,10
 db '|                                                  |',13,10
 db '====================================================',13,10
 db '$'

notFoundMsg db 13,10
 db '====================================================',13,10
 db '|                  SEARCH RESULT                   |',13,10
 db '====================================================',13,10
 db '|                                                  |',13,10
 db '|              ELEMENT NOT FOUND!                  |',13,10
 db '|                                                  |',13,10
 db '====================================================',13,10
 db '$'

targetResult db 13,10,'  TARGET VALUE : $'
positionMsg db 13,10,'  POSITION     : $'

againMsg db 13,10
 db '====================================================',13,10
 db '  [1] SEARCH AGAIN',13,10
 db '  [2] RETURN TO MAIN MENU',13,10
 db '  [3] EXIT SYSTEM',13,10
 db '====================================================',13,10
 db '  ENTER CHOICE: $'

goodbyeMsg db 13,10
 db '====================================================',13,10
 db '|                                                  |',13,10
 db '|          THANK YOU FOR USING OUR SYSTEM          |',13,10
 db '|                                                  |',13,10
 db '|              PROJECT TERMINATED                  |',13,10
 db '|                                                  |',13,10
 db '====================================================',13,10
 db '$'

newLine db 13,10,'$'

; ============================================================
; CODE SEGMENT
; ============================================================

.code

main proc

    mov ax,@data
    mov ds,ax

; ============================================================
; WELCOME SCREEN
; ============================================================

    mov ax,0003h
    int 10h

    lea dx,welcomeMsg
    mov ah,09h
    int 21h

    call WaitEnter

; ============================================================
; MAIN MENU
; ============================================================

mainMenu:

    mov ax,0003h
    int 10h

    lea dx,menuMsg
    mov ah,09h
    int 21h

    mov ah,01h
    int 21h

    mov choice,al

    call FlushInput

    cmp choice,'1'
    je startSearch

    cmp choice,'2'
    je aboutProject

    cmp choice,'3'
    je exitProgram

    jmp mainMenu

; ============================================================
; ABOUT PROJECT
; ============================================================

aboutProject:

    mov ax,0003h
    int 10h

    lea dx,aboutMsg
    mov ah,09h
    int 21h

    call WaitEnter

    jmp mainMenu

; ============================================================
; START SEARCH
; ============================================================

startSearch:

    mov ax,0003h
    int 10h

    lea dx,inputHeader
    mov ah,09h
    int 21h

; ============================================================
; INPUT NUMBER OF ELEMENTS
; ============================================================

inputN:

    lea dx,enterN
    mov ah,09h
    int 21h

    call ReadNum

    jc invalidN

    cmp ax,1
    jb invalidN

    cmp ax,20
    ja invalidN

    mov n,ax

    mov inputRemaining,ax

    xor si,si

; ============================================================
; INPUT ARRAY ELEMENTS
; ============================================================

inputArray:

    lea dx,enterElement
    mov ah,09h
    int 21h

    ; Display element number

    mov ax,n
    sub ax,inputRemaining
    inc ax

    call PrintNum

    mov dl,':'
    mov ah,02h
    int 21h

    call ReadNum

    jc invalidElement

    mov [arr+si],ax

    add si,2

    dec inputRemaining

    cmp inputRemaining,0
    jne inputArray

; ============================================================
; AUTOMATIC SORTING
; ============================================================

    lea dx,sortingMsg
    mov ah,09h
    int 21h

    call BubbleSort

; ============================================================
; DISPLAY SORTED ARRAY
; ============================================================

    lea dx,sortedHeader
    mov ah,09h
    int 21h

    call DisplayArray

; ============================================================
; INPUT TARGET
; ============================================================

inputTarget:

    lea dx,enterTarget
    mov ah,09h
    int 21h

    call ReadNum

    jc invalidTarget

    mov target,ax

; ============================================================
; SEARCH EXECUTION
; ============================================================

    lea dx,searchHeader
    mov ah,09h
    int 21h

    call BinarySearch

; ============================================================
; DISPLAY RESULT
; ============================================================

    cmp found,1
    je showFound

    lea dx,notFoundMsg
    mov ah,09h
    int 21h

    mov ax,target

    lea dx,targetResult
    mov ah,09h
    int 21h

    mov ax,target
    call PrintNum

    jmp resultMenu

showFound:

    lea dx,foundMsg
    mov ah,09h
    int 21h

    lea dx,targetResult
    mov ah,09h
    int 21h

    mov ax,target
    call PrintNum

    lea dx,positionMsg
    mov ah,09h
    int 21h

    mov ax,position
    inc ax
    call PrintNum

    jmp resultMenu

; ============================================================
; INPUT ERRORS
; ============================================================

invalidN:

    lea dx,invalidNMsg
    mov ah,09h
    int 21h

    jmp inputN

invalidElement:

    lea dx,invalidMsg
    mov ah,09h
    int 21h

    jmp inputArray

invalidTarget:

    lea dx,invalidMsg
    mov ah,09h
    int 21h

    jmp inputTarget

; ============================================================
; RESULT MENU
; ============================================================

resultMenu:

    lea dx,againMsg
    mov ah,09h
    int 21h

    mov ah,01h
    int 21h

    mov choice,al

    call FlushInput

    cmp choice,'1'
    je startSearch

    cmp choice,'2'
    je mainMenu

    cmp choice,'3'
    je exitProgram

    jmp resultMenu

; ============================================================
; EXIT PROGRAM
; ============================================================

exitProgram:

    mov ax,0003h
    int 10h

    lea dx,goodbyeMsg
    mov ah,09h
    int 21h

    mov ah,4Ch
    int 21h

main endp

; ============================================================
; PROCEDURE: WAIT FOR ENTER
; ============================================================

WaitEnter proc

waitEnterLoop:

    mov ah,08h
    int 21h

    cmp al,13
    jne waitEnterLoop

    ret

WaitEnter endp

; ============================================================
; PROCEDURE: FLUSH INPUT
; Consume characters until Enter.
; ============================================================

FlushInput proc

flushLoop:

    mov ah,08h
    int 21h

    cmp al,13
    jne flushLoop

    ret

FlushInput endp

; ============================================================
; PROCEDURE: READ DECIMAL NUMBER
; Supports unsigned numbers 0-65535.
; AX = number, CF=0 valid, CF=1 invalid.
; ============================================================

ReadNum proc

    push bx
    push cx
    push dx
    push si

    xor bx,bx

    mov badInput,0
    mov digitCount,0

readLoop:

    mov ah,01h
    int 21h

    cmp al,13
    je finishRead

    cmp al,'0'
    jb invalidCharacter

    cmp al,'9'
    ja invalidCharacter

    cmp digitCount,5
    jae invalidCharacter

    sub al,'0'

    xor ah,ah

    mov si,ax

    mov ax,bx

    mov cx,10

    mul cx

    cmp dx,0
    jne invalidCharacter

    add ax,si

    jc invalidCharacter

    mov bx,ax

    inc digitCount

    jmp readLoop

invalidCharacter:

    mov badInput,1

    jmp readLoop

finishRead:

    cmp badInput,0
    jne readError

    cmp digitCount,0
    je readError

    mov ax,bx

    pop si
    pop dx
    pop cx
    pop bx

    clc
    ret

readError:

    pop si
    pop dx
    pop cx
    pop bx

    stc
    ret

ReadNum endp

; ============================================================
; PROCEDURE: BUBBLE SORT
; ============================================================

BubbleSort proc

    push ax
    push bx
    push cx
    push si
    push di

    mov ax,n

    dec ax

    mov sortCount,ax

    cmp ax,0
    je sortFinished

outerSort:

    mov cx,sortCount

    xor si,si

innerSort:

    mov ax,[arr+si]

    mov di,si

    add di,2

    mov bx,[arr+di]

    cmp ax,bx

    jbe noSwap

    mov [arr+si],bx

    mov [arr+di],ax

noSwap:

    add si,2

    loop innerSort

    dec sortCount

    cmp sortCount,0
    jne outerSort

sortFinished:

    pop di
    pop si
    pop cx
    pop bx
    pop ax

    ret

BubbleSort endp

; ============================================================
; PROCEDURE: DISPLAY ARRAY
; ============================================================

DisplayArray proc

    push ax
    push cx
    push si

    mov cx,n

    xor si,si

displayLoop:

    mov ax,[arr+si]

    call PrintNum

    mov dl,' '
    mov ah,02h
    int 21h

    add si,2

    loop displayLoop

    lea dx,newLine
    mov ah,09h
    int 21h

    pop si
    pop cx
    pop ax

    ret

DisplayArray endp

; ============================================================
; PROCEDURE: BINARY SEARCH
; ============================================================

BinarySearch proc

    mov found,0

    ; LOW = 0

    mov low,0

    ; HIGH = n-1

    mov ax,n

    dec ax

    mov high,ax

binaryLoop:

    ; Check LOW > HIGH

    mov ax,low

    cmp ax,high

    ja searchFinished

    ; MID = LOW + (HIGH-LOW)/2

    mov ax,high

    sub ax,low

    shr ax,1

    add ax,low

    mov mid,ax

    ; Calculate byte offset

    mov si,mid

    shl si,1

    ; Display iteration heading

    lea dx,iterationMsg
    mov ah,09h
    int 21h

    ; Display LOW

    lea dx,lowMsg
    mov ah,09h
    int 21h

    mov ax,low
    call PrintNum

    ; Display MID

    lea dx,midMsg
    mov ah,09h
    int 21h

    mov ax,mid
    call PrintNum

    ; Display HIGH

    lea dx,highMsg
    mov ah,09h
    int 21h

    mov ax,high
    call PrintNum

    ; Display middle value

    lea dx,valueMsg
    mov ah,09h
    int 21h

    mov ax,[arr+si]
    call PrintNum

    ; Compare middle value with target

    mov ax,[arr+si]

    cmp ax,target

    je foundElement

    ja searchLeft

    ; Target greater than middle value

searchRight:

    mov ax,mid

    inc ax

    mov low,ax

    jmp binaryLoop

    ; Target smaller than middle value

searchLeft:

    cmp mid,0

    je searchFinished

    mov ax,mid

    dec ax

    mov high,ax

    jmp binaryLoop

foundElement:

    mov found,1

    mov ax,mid

    mov position,ax

searchFinished:

    ret

BinarySearch endp

; ============================================================
; PROCEDURE: PRINT DECIMAL NUMBER
; Input: AX
; ============================================================

PrintNum proc

    push bx
    push cx
    push dx

    cmp ax,0

    jne printNonZero

    mov dl,'0'

    mov ah,02h

    int 21h

    jmp printDone

printNonZero:

    xor cx,cx

    mov bx,10

divideLoop:

    xor dx,dx

    div bx

    push dx

    inc cx

    cmp ax,0

    jne divideLoop

printDigits:

    pop dx

    add dl,'0'

    mov ah,02h

    int 21h

    loop printDigits

printDone:

    pop dx
    pop cx
    pop bx

    ret

PrintNum endp

; ============================================================
; END OF BINARY SEARCH MANAGEMENT SYSTEM
; ============================================================

end main





