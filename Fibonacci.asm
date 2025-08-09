.model small
.stack 100h
.data
msg db 13,10,'Fibonacci: $'
newline db 13,10,'$'

.code
main:
    mov ax, @data
    mov ds, ax
    ; Display message
    lea dx, msg
    mov ah, 09h
    int 21h
    mov cx, 10        ; number of terms
    mov ax, 0         ; first term
    mov bx, 1         ; second term
    ; Print first term
    call print_num
    call print_newline
fibo_loop:
    mov dx, bx        ; move second to dx (for display)
    call print_num
    call print_newline
    ; Calculate next = ax + bx
    add ax, bx
    xchg ax, bx       ; now bx = next term, ax = old second
    loop fibo_loop
    ; Exit
    mov ah, 4Ch
    int 21h
; Print number in DX
print_num proc
    push ax
    push bx
    push cx
    push dx
    mov cx, 0
    mov ax, dx
print_loop:
    xor dx, dx
    mov bx, 10
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne print_loop

print_digits:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print_digits
    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_num endp
print_newline proc
    lea dx, newline
    mov ah, 09h
    int 21h
    ret
print_newline endp
end main
