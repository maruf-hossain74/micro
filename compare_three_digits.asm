.model small
.stack 100h
.data

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov al, 01h
    mov bl, 07h
    
    cmp al, bl
    jl swap 
    
    mov cl, al
    jmp next
    
    swap:
        mov cl, bl  
        
    next:
        mov dl, 04h
        
        cmp cl, dl
        ja done
        mov cl, dl
    done:         
        add cl, 30h
        mov al, cl
        mov ah, 0Eh
        int 10h 
        
        mov ah, 4ch
        int 21h
end main
        
        