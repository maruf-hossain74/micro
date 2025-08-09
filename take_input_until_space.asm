.model small
.stack 100h
.data
    msg db 'enter characters (blank space for terminate): $'
    buffer db 100 dup(0)
.code
main proc
    mov ax, @data   
    mov ds, ax
    
    lea ax, msg
    mov ah, 09h
    int 21h
    
    lea di, buffer
    
    loop_here:
        mov ah, 01h
        int 21h
        
        cmp al, ' '
        je terminate
        
        mov [di], al
        inc di 
        call loop_here
    
    
    terminate:
        mov [di], 0
    
    mov ah, 4ch
    int 21h
end main
