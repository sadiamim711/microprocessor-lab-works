; substraction by taking input from user 
.model small 
,stack 100h 
.data 
first db "Enter your first Number : $"
second db 13,10, "Enter your seocond Number : $"
sub1 db 13,10,"Your sub : $"
.code 

main proc 
    mov ax,@data 
    mov ds,ax 
    
    lea dx,first 
    mov ah,9h 
    int 21h 
    
    mov ah,1h  
    int 21h 
    
    mov bl,al 
    sub bl,48 
    
    lea dx,second 
    mov ah,9h 
    int 21h 
    
    mov ah,1h 
    int 21h 
    
    mov bh,al
    sub bh,30h 
    
    lea dx,sub1 
    mov ah,9h 
    int 21h 
    
    add bl,bh
    mov dl,bl
    add dl,30h 
    mov ah,2h 
    int 21h 
    
    
    exit; 
    mov ah,4ch 
    int 21h 
    
    main endp 
end main 
   
    
    