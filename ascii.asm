;ascii pattern print 
.model small 
.stack 100h 
.data 
.code 

main proc 
    mov ax,@data 
    mov ds,ax
    
    mov cx,65 
    mid: 
    mov bx,cx 
    
    mov cx,6 
    final: 
    mov dl,bl
    mov ah,2h 
    int 21h 
    inc bl
    cmp bl,91 
    je exit
    loop final 
    inc bl
    mov dl,13 
    int 21h 
    
    mov dl,10
    int 21h
    mov cx,bx
    loop mid 
    
    exit:
    mov ah,4ch 
    int 21h 
    
    main endp 
end main 
    
    
    
