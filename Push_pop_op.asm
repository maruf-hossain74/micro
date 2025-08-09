.model small
.stack 100h

.data
msg db 13,10,'PUSH & POP Done$'

.code
main:
    mov ax, @data
    mov ds, ax

    ; Initialize stack segment (optional if .stack used)
    ; mov ax, @stack
    ; mov ss, ax
    ; mov sp, 100h

    ; Load values
    mov ax, 1234h
    mov bx, 5678h

    ; Push to stack
    push ax
    push bx

    ; Clear registers
    xor ax, ax
    xor bx, bx

    ; Pop from stack (LIFO)
    pop bx
    pop ax

    ; Display message (AX should be 1234h, BX = 5678h)
    lea dx, msg
    mov ah, 09h
    int 21h

    ; Exit
    mov ah, 4Ch
    int 21h

end main
