.model small
.stack 100h

.data
    prompt1 db 'Enter first capital letter: $'  ; Prompt for first letter
    prompt2 db 'Enter second capital letter: $' ; Prompt for second letter
    res db 'The absolute order is: $'           ; Message before displaying letters

.code
main:
    mov ax, @data      ; Load address of data segment
    mov ds, ax         ; Initialize DS register for data access

    ; ============================
    ; Prompt and read first letter
    ; ============================
    lea dx, prompt1    ; Load address of first prompt into DX
    mov ah, 09h        ; DOS function: Display string (terminated by '$')
    int 21h            ; Print "Enter first capital letter:"

    mov ah, 01h        ; DOS function: Read character from keyboard (with echo)
    int 21h            ; Read the first letter into AL
    mov bl, al         ; Store the first letter in BL

    ; Move to next line after input for neat output
    mov ah, 0Eh        ; BIOS teletype function
    mov al, 0Dh        ; Carriage return
    int 10h
    mov al, 0Ah        ; Line feed
    int 10h

    ; =============================
    ; Prompt and read second letter
    ; =============================
    lea dx, prompt2    ; Load address of second prompt into DX
    mov ah, 09h        ; DOS display string
    int 21h            ; Print "Enter second capital letter:"

    mov ah, 01h        ; DOS read character
    int 21h            ; Read second letter into AL
    mov bh, al         ; Store the second letter in BH

    ; Move to next line after input
    mov ah, 0Eh
    mov al, 0Dh
    int 10h
    mov al, 0Ah
    int 10h

    ; =========================================
    ; Display result message before comparison
    ; =========================================
    lea dx, res        ; Load address of result message
    mov ah, 09h        ; DOS display string
    int 21h            ; Print "The absolute order is:"

    ; ==============================
    ; Compare and order the letters
    ; ==============================
    mov al, bl         ; Copy first letter into AL
    cmp al, bh         ; Compare with second letter in BH
    jl display_in_order ; If AL < BH, letters are already in order

    ; Otherwise, swap BL and BH
    mov al, bh         ; AL = BH
    mov bh, bl         ; BH = BL
    mov bl, al         ; BL = old BH

display_in_order:
    ; ==============================
    ; Display letters in correct order
    ; ==============================
    mov ah, 0Eh        ; BIOS teletype output
    mov al, bl         ; First letter
    int 10h

    mov al, bh         ; Second letter
    int 10h

    ; New line after result
    mov al, 0Dh
    int 10h
    mov al, 0Ah
    int 10h

    ; ==============================
    ; Exit program
    ; ==============================
    mov ah, 4Ch        ; DOS terminate program
    mov al, 0          ; Return code 0
    int 21h

end main
