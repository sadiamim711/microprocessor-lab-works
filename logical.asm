; logical (and,or,xor)
;101b
;111b
;AND : 101b = 5='5'
;OR: 111b = 7='7'
;Xor: 010b = 2= '2'
.model small
.stack 100h 
.data 
andmsg db "AND RESULT :$"
ormsg db 13,10,"OR Result : $"
xormsg db 13,10,"Xor Result : $"

.code 


main proc 
    mov ax,@data 
    mov ds,ax
    
    lea dx,andmsg 
    mov ah,9h
    int 21h
    
    ;and operation 
    mov bl,101b 
    and bl,111b 
    mov dl,bl
    add dl,48
    mov ah,2h
    int 21h 
    
    lea dx,ormsg 
    mov ah,9h 
    int 21h
    
    ;or operation 
    mov bl,00001001b
    or bl,00000001b 
    mov dl,bl
    add dl,48  
    mov ah,2h 
    int 21h  
    
    
    lea dx,xormsg 
    mov ah,9h
    int 21h 
    
    ;xor operation 
    mov bl,101b;00001001b
    xor bl,111b;00000000b 
    mov dl,bl
    add dl,48
    mov ah,2h
    int 21h 
    
    
    
    exit: 
    mov ah,4ch 
    int 21h 
    main endp 
end main 


    