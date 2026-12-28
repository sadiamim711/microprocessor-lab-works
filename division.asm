; division 
; 9/2 = 4 and remainder =1 

.model small 
.stack 100h 
.data 
.code
main proc 
    
    
    mov ax,@data 
    mov ds,ax 
    
    xor ah,ah
    mov al,9
    mov bl,2 
    div bl
    
    mov cl,ah
    
    mov dl,al
    add dl,48
    
    mov ah,2h 
    int 21h 
    
    ; remainder 
    mov dl,13 ; 13 = carriage return  
    mov ah,2h 
    int 21h 
    
    mov dl,10 ; 10 = line Feed 
    mov ah,2h 
    int 21h 
    
    mov dl,cl
    add dl,48 
    int 21h 
    
    
    
    exit: 
    mov ah,4ch
    int 21h 
    
    
   main endp 
end main 