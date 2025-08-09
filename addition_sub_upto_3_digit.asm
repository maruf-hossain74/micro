.model small
.stack 100h

.data
num1 dw 123       ; First number (3-digit)
num2 dw 456       ; Second number (3-digit)
msg1 db 'Addition Result: $'
msg2 db 'Subtraction Result: $'
newline db 13, 10, '$'

.code
main:
    mov ax, @data
    mov ds, ax

    ; Display "Addition Result:"
    lea dx, msg1
    mov ah, 09h
    int 21h

    ; Load numbers
    mov ax, num1
    mov bx, num2

    ; Add
    add ax, bx
    call print_number

    ; Newline
    lea dx, newline
    mov ah, 09h
    int 21h

    ; Display "Subtraction Result:"
    lea dx, msg2
    mov ah, 09h
    int 21h

    ; Load original values again
    mov ax, num1
    mov bx, num2

    ; Subtract
    sub ax, bx
    call print_number

    ; Exit
    mov ah, 4ch
    int 21h

; -----------------------------
; Procedure to print number in AX
; -----------------------------
print_number proc
    push ax
    push bx
    push cx
    push dx

    mov cx, 0        ; digit count

print_loop:
    mov dx, 0
    mov bx, 10
    div bx           ; AX ÷ 10 ? quotient in AX, remainder in DX
    push dx          ; save remainder (digit)
    inc cx
    cmp ax, 0
    jne print_loop

print_digits:
    pop dx
    add dl, '0'      ; convert to ASCII
    mov ah, 02h
    int 21h
    loop print_digits

    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_number endp

end main
