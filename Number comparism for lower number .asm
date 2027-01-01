;Number comparism for lower number 
; enter two numbers : 89
; largest number : 8
; jle = jump if less of equal 
;jbe = jump if below or equal 
.model small 
.stack 100h 
.data 
input db 13,10, "Give your numbers : $"
output db 13,10,"The small number is :$"
.code 

main proc 
    mov ax,@data 
    mov ds,ax 
    
    lea dx,input 
    mov ah,9h 
    int 21h 
    
    mov ah,1h
    int 21h 
    mov bl,al
    
    mov ah,1h
    int 21h 
    mov bh,al  
    
    
    lea dx,output 
    mov ah,9h 
    int 21h 
    
    cmp bl,bh
    jle seg1 
    mov dl,bh
    mov ah,2h 
    int 21h 
    jmp exit 
    
    seg1: 
    mov dl,bl 
    mov ah,2h
    int 21h 
    jmp exit 
    
    exit :
    mov ah,4ch 
    int 21h 
    
    main endp 
end main 
     
     
