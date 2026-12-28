; substraction 
; 8-3 =5 
.model small 
.stack 100h 
.data 
.code


mode proc 
    mov ax,@data 
    mov ds,ax 
    mov al,3 
    mov dl,8 
    sub dl,al 
    add dl,48
    
    mov ah,2h ; char print
    int 21h 
    
    exit: 
    mov ah,4ch 
    int 21h 
    
    main endp 


end main 

