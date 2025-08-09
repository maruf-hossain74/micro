.model small
.stack 100h
.data
    num1 dw 123      ; First number
    num2 dw 5        ; Second number
    product dw ?
    quotient dw ?
    remainder dw ?
.code
main:
    mov ax, @data
    mov ds, ax

    ; Multiplication
    mov ax, num1
    mov bx, num2
    mul bx           ; AX * BX -> DX:AX (DX=high, AX=low)
    mov product, ax  ; Store only lower 16 bits

    ; Division
    mov ax, num1
    mov dx, 0        ; Clear DX before division
    div bx           ; AX / BX => Quotient in AL, Remainder in AH
    mov quotient, ax
    mov remainder, dx

    ; Exit program
    mov ah, 4ch
    int 21h
end main
