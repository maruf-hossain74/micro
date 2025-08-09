.model small
.stack 100h

.data
num db 0b10110010     ; Original bit pattern
msg db 13,10, 'Reversed: $'

.code
main:
    mov ax, @data
    mov ds, ax

    mov al, num     ; original byte
    xor bl, bl      ; reversed result
    mov cl, 8       ; bit counter

reverse_loop:
    ror al, 1       ; move LSB to CF
    rcl bl, 1       ; insert CF to left of BL
    dec cl
    jnz reverse_loop

    ; Display message
    lea dx, msg
    mov ah, 09h
    int 21h

    ; Display reversed byte in binary (optional)
    ; Here, we display in hexadecimal for simplicity
    mov ah, 0
    mov al, bl
    call print_hex

    ; Exit
    mov ah, 4ch
    int 21h

;-------------------------
; Hex print procedure
;-------------------------
print_hex proc
    push ax
    mov ah, 0
    mov bl, al
    mov cl, 4
    call print_nibble
    mov al, bl
    and al, 0Fh
    call print_nibble
    pop ax
    ret
print_hex endp

print_nibble proc
    and al, 0Fh
    add al, '0'
    cmp al, '9'
    jbe skip
    add al, 7
skip:
    mov dl, al
    mov ah, 02h
    int 21h
    ret
print_nibble endp

end main
