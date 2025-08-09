.model small
.stack 100h
.data
.code
main:
    mov ax, @data
    mov ds, ax

    mov cx, 80          ; Set loop count to 80
    mov ah, 0Eh         ; BIOS teletype function to display character
    mov al, '*'         ; ASCII for star

print_loop:
    int 10h             ; Display character in AL
    loop print_loop     ; Loop CX times

    ; Exit program
    mov ah, 4Ch
    int 21h
end main
