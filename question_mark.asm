.model small
.stack 100h
.data
.code
main:
    mov ax, @data
    mov ds, ax

    mov ah, 0Eh      ; BIOS teletype function
    mov al, '?'      ; ASCII for '?'
    int 10h          ; Display character

    mov ah, 4Ch      ; Exit program
    int 21h
end main
