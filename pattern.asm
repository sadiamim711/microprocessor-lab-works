;CX = 5 ; counter register     
; dec order '*'pattern print 
; *****
;****
;***
;**
;* 
.model small 
.stack 100h 
.data 
.code 


main proc 
    mov ax,@data 
    mov ds,ax 
    
    mov cx,5
    outer_loop:
    mov bx,cx 
    inner_loop: 
    mov dl,"*"
    mov ah,2h 
    int 21h 
    loop inner_loop 
    mov dl,13 
    int 21h 
    mov dl,10 
    int 21h 
    
    mov cx,bx 
    loop outer_loop 
     
    
    exit: 
    mov ah,4ch 
    int 21h 
    
    
    main endp 
end main 