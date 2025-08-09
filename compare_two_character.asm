.model small
.stack 100h
.data
.code
main:
    mov ax, @data
    mov ds, ax

    mov al, 'K'     ; First character
    mov bl, 'M'     ; Second character

    cmp al, bl
    jl  print_al    ; If AL < BL, print AL
    mov al, bl      ; Else, move BL into AL

print_al:
    mov ah, 0Eh     ; Teletype output
    int 10h         ; Display AL

    ; Exit
    mov ah, 4Ch
    int 21h
end main
