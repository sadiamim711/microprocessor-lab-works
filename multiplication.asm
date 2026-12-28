; multiplication 
; 4*2=8

.model small 
.stack 100h 
.data 
.code 

main proc
    mov ax,@data 
    mov ds,ax    
    mov al,4 
    mov bl,2 
    mul bl
    mov dl,al
    add dl,48
    
    mov ah,2h 
    int 21h 
    
    exit: 
    mov ah,4ch 
    int 21h 
    
    main endp 


end main 
    