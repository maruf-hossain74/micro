.model small
.stack 100h
.data
    msg1 db 'Enter a character: $'
    msg2 db 'Yes you Entered: $'
.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov dx, offset msg1
    mov ah, 09h
    int 21h
    
    mov ah, 01h
    int 21h 
    mov bl, al
    
    mov ah, 0Eh
    mov al, 0Dh
    int 10h
    
    mov al, 0Ah
    int 10h
    
    cmp bl, 'y'
    je print
    cmp bl, 'Y'
    jne terminate
    
    print:
        mov dx, offset msg2   
        mov ah, 09h
        int 21h 
        
        mov ah, 0Eh
        mov al, bl
        int 10h 
        
    terminate:
        mov ah, 4ch
        int 21h