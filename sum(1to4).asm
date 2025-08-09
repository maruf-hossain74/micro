.model small
.stack 100h
.data
.code
main:
    mov ax, @data
    mov ds, ax

    mov al, 0
    mov bl, 1
    add al, bl
    mov bl, 2
    add al, bl
    mov bl, 3
    add al, bl
    mov bl, 9
    add al, bl      ; AL = 10 decimal

    mov ah, 0       ; Clear AH for DIV
    mov cl, 10
    div cl          ; AX / 10; AL=quotient, AH=remainder

    mov dl, ah      ; Save remainder in DL before int 10h

    add al, '0'     ; Convert quotient to ASCII
    mov ah, 0Eh
    int 10h

    mov al, dl      ; Load remainder for printing
    add al, '0'     ; Convert to ASCII
    mov ah, 0Eh
    int 10h

    mov ah, 4Ch     ; Terminate program
    int 21h
end main
