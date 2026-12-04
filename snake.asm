; Snake game in x86-64 assembly

default rel

extern GetStdHandle
extern SetConsoleCursorPosition
extern ExitProcess
extern WriteFile

global game_loop

section .data
    msg db "@"
    length_msg equ $ - msg

    posX dq 10
    posY dq 5

section .bss
    stdout resq 1
    written resd 1

section .text
game_loop:
    sub rsp, 40
    mov rcx, -11            ; Screen
    call GetStdHandle
    mov [stdout], rax
    mov rcx, [posX]
    mov rdx, [posY]
    call move_cursor
    lea rdx, [msg]
    mov r8, length_msg
    call print
    mov rcx, 0
    call ExitProcess

; rcx = X, rdx = Y
move_cursor:
    sub rsp, 40
    shl rdx, 16             ; rdx = [ Y | X ]
    or rdx, rcx
    mov rcx, [stdout]
    call SetConsoleCursorPosition
    add rsp, 40
    ret

; rdx = text, r8 = length
print:
    sub rsp, 40
    mov rcx, [stdout]
    lea r9, [written]
    mov qword [rsp+32], 0
    call WriteFile
    add rsp, 40
    ret
