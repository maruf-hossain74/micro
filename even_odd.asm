.model small
.stack 100h
.data
    num db 5
    even_msg db 'Even$'
    odd_msg db 'Odd$'
.code
main:
    mov ax, @data
    mov ds, ax

    mov al, num
    and al, 1
    jz even

odd:
    lea dx, odd_msg
    mov ah, 09h
    int 21h
    jmp exit

even:
    lea dx, even_msg
    mov ah, 09h
    int 21h

exit:
    mov ah, 4ch
    int 21h
end main
