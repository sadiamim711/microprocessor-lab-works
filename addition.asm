; addition 
; 8+1 
.model small ; 1 core segment + 1 data segment 
.stack 100h
.data 
.code



main proc 
    mov ax,@data 
    mov ds,ax ; ds mane data segment activate 
    mov al, 8 
    mov dl, 1 
    add dl,al 
    ; decimal ke ascii te nite hobe dl = 9 eta decimal ; input nile oita ascii hishebe nei
    add dl, '0'
    
    
    mov ah,9h ; char print 
    int 21h 
    
    exit: 
    mov ah,4ch 
    int 21h 
    
    main endp 


end main 
