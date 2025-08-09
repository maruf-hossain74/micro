.model small
.stack 100h
.data
    msgAPlus db 'Grade: A+$',0
    msgA db 'Grade: A$',0
    msgB db 'Grade: B$',0
    msgC db 'Grade: C$',0
    msgInput db 'Enter your marks (0-100): $'
    buffer db 3, ?, 3 dup('$')  ; input buffer
.code
main:
    mov ax, @data
    mov ds, ax

    ; Prompt user to enter marks
    mov ah, 09h
    lea dx, msgInput
    int 21h

    ; Read input as string
    lea dx, buffer
    mov ah, 0Ah
    int 21h

    ; Convert string to number
    lea si, buffer+2       ; Skip first two bytes of buffer
    xor ax, ax
    xor cx, cx

next_digit:
    mov bl, [si]
    cmp bl, 13             ; Enter key (carriage return)?
    je done_input
    sub bl, '0'
    mov bh, 0
    mov cx, ax
    shl ax, 1              ; ax = ax * 2
    shl cx, 2              ; cx = cx * 4
    add ax, cx             ; ax = ax * 10
    add ax, bx             ; ax = ax + digit
    inc si
    jmp next_digit

done_input:
    ; AX = number
    ; Compare and print grade
    mov bx, ax

    cmp bx, 80
    jae printAPlus

    cmp bx, 70
    jae printA

    cmp bx, 60
    jae printB

    ; Else print C
    lea dx, msgC
    jmp printMsg

printB:
    lea dx, msgB
    jmp printMsg

printA:
    lea dx, msgA
    jmp printMsg

printAPlus:
    lea dx, msgAPlus

printMsg:
    mov ah, 09h
    int 21h

    ; Exit
    mov ah, 4ch
    int 21h
end main
