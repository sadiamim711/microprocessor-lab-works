; addition by taking user input 
; give me the First number :a
; give me the second number: b
; sum of given two numbers : a+b 

.model small
.stack 100h 
.data 
first db "Enter your first Number :$ "
second db 13,10, "Enter your second Number : $" 
sum db 13,10, "Your Sum is : $"
.code 


main proc 
    mov ax,@data 
    mov ds,ax
    
    ; print string 
    lea dx, first
    mov ah,9h 
    int 21h 
    
    ; first number input 
    mov ah,1h ; user input    
    int 21h 
    mov bl,al; al = input taker 
    sub bl,48 
    
    ; print string 
    lea dx, second
    mov ah,9h 
    int 21h 
    
    ; first number input 
    mov ah,1h ; user input    
    int 21h 
    mov bh,al; al = input taker 
    sub bh,48 
    
    ; print string 
    lea dx, sum
    mov ah,9h 
    int 21h 
    
    
    add bl,bh
    mov dl,bl
    add dl, 48 
    mov ah,2h 
    int 21h 
    
    
    
    exit: 
    mov ah,4ch 
    int 21h 
    
    
    main endp 
end main 
