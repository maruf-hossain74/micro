.model small
.stack 100h
.data
    msg db 'Enter an uppercase letter: $'
.code
main:
    mov ax, @data
    mov ds, ax

    ; Print prompt
    mov ah, 09h
    lea dx, msg
    int 21h

    ; Read character with echo
    mov ah, 01h
    int 21h
    mov bl, al        ; save input character

    ; Check if character is uppercase (A-Z)
    cmp al, 'A'
    jb not_uppercase  ; if below 'A', not uppercase
    cmp al, 'Z'
    ja not_uppercase  ; if above 'Z', not uppercase

    ; Convert to lowercase by adding 32
    add al, 20h

not_uppercase:
    ; Print the character (lowercase or original)
    mov ah, 0Eh       ; BIOS teletype function
    int 10h

    ; Terminate program
    mov ah, 4Ch
    int 21h
end main
