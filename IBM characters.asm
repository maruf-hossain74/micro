.model small
.stack 100h
.data
    msg db 'IBM Extended ASCII Characters:$'
.code
main:
    mov ax, @data
    mov ds, ax

    ; Display heading message using DOS int 21h
    lea dx, msg
    mov ah, 09h
    int 21h

    mov cx, 255         ; Number of characters to display (1–255)

    mov al, 1           ; Start from ASCII 1 (ASCII 0 is non-printable)

display_loop: 
    mov ah, 0Eh
    int 10h             ; Print character in AL
    inc al              ; Next ASCII character
    call display_loop   ; Repeat until all printed

    ; Exit program
    mov ah, 4Ch
    int 21h
end main
