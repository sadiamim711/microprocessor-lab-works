;multiplication 
;put your 1st num
; put your 2nd num
;your multication result : 

.model small 
.stack 100h 
.data 
a db "Put your 1st num : $"
b db 13,10,"Put your second num : $"
c db 13,10,"Your mulplication result : $"

.code 

main proc 
    mov ax,@data 
    mov ds,ax
    
    lea dx,a
    mov ah,9h
    int 21h 
    
    mov ah,1h
    int 21h 
    mov bl,al
    sub bl,48
    
    lea dx,b
    mov ah,9h 
    int 21h 
    
    mov ah,1h
    int 21h 
    mov bh,al
    sub bh,48
    
    lea dx,c
    mov ah,9h
    int 21h
    
    mov al,bl
    mul bh
    add al,48
    mov dl,al
    mov ah,2h 
    int 21h 
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main