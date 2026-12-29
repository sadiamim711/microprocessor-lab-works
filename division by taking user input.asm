;enter divisor 
; enter divisor 
; your quotient 
;your remainder 

.model small ; 1 core segment + 1 data segment 
.stack 100h ; 256 bytes 
.data 


divided db "Enter Dividend: $"
divisor db 13,10, "Enter Divisor : $"
quotion db 13,10,"Your Quotient: $"
remainder db 13,10,"Your Remainder : $"
error db 13,10, "Underfine!!$"
.code 

main proc
    mov ax,@data 
    mov ds , ax
    
    ; dividend string print 
    lea dx,divisor 
    mov ah,9h ; string print 
    int 21h 
    
    ; dividend user input   
    mov ah,1h ; user input 
    int 21h 
    mov bl,al 
    sub bl,30h 
    
    ; divisor string print 
    lea dx,divisor 
    mov ah,9h 
    int 21h 
    
    ; divisor input 
    mov ah,1h   
    int 21h 
    mov bh, al 
    sub bh,30h 
    
   
    ; corner case 
    cmp bh,0 
    je undefine 
    ; quotient 
    lea dx,quotion 
    mov ah,9h 
    int 21h 
    mov al,bl 
    xor ah,ah 
    div bh
    mov ch,ah
    mov dl,al
    add dl,48 
    mov ah,2h 
    int 21h 
    
    ;remainder 
    lea dx,remainder
    mov ah,9h 
    int 21h 
    
    mov dl,ch
    add dl,48
    mov ah,2h
    int 21h 
    
    
    jmp exit 
    
    
    
    undefine: 
    lea dx,error
    mov ah,9h 
    int 21h 
    
    exit: 
    mov ah,4ch 
    int 21h 
    main endp 
end main 
    
    
    
    
    
    
