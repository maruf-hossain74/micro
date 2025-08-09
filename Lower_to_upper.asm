.model small
.stack 100h
.data
    msg db 'Enter a lowercase letter: $'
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

    ; Check if character is lowercase (a-z)
    cmp al, 'a'
    jb not_lowercase  ; if below 'a', not lowercase
    cmp al, 'z'
    ja not_lowercase  ; if above 'z', not lowercase

    ; Convert to uppercase by subtracting 32
    sub al, 20h

not_lowercase:
    ; Print the character (uppercase or original)
    mov ah, 0Eh       ; BIOS teletype function
    int 10h

    ; Terminate program
    mov ah, 4Ch
    int 21h
end main
