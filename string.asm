.model small 
.stack 100h 
.data 
msg db "Hello abdullah$"
.code 

main proc 
    mov ax,@data 
    mov ds,ax 
    lea dx,msg  ; string load 
    mov ah,9h ; string print 
    int 21h 
    
    
    exit:
    mov ah,4ch 
    int 21h 
    
    
   main endp 
end main 


