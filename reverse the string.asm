.model small
.stack 100h

.data
str db 'HELLO$', 0      ; Original string ending with '$'
len dw 5                ; Length of string (excluding $)
msg db 13,10,'Reversed: $'

.code
main:
    mov ax, @data
    mov ds, ax

    ; Reverse logic
    mov si, 0
    mov di, len
    dec di

rev_loop:
    cmp si, di
    jge done
    ; Swap str[si] and str[di]
    mov al, str[si]
    mov bl, str[di]
    mov str[si], bl
    mov str[di], al
    inc si
    dec di
    jmp rev_loop

done:
    ; Display message
    lea dx, msg
    mov ah, 09h
    int 21h

    ; Display reversed string
    lea dx, str
    mov ah, 09h
    int 21h

    ; Exit
    mov ah, 4Ch
    int 21h

end main
