;Enter Higher Case : S 
; This is your lower Case : s
.model small 
.stack 100h 
.data 
lower db 13,10,"Enter lower Case : $ "
higher db 13,10,"This is your Higher Case :$ "
.code 

main proc 
    mov ax,@data 
    mov ds,ax 
    
    ; lower msg print 
    lea dx,lower 
    mov ah,9h 
    int 21h 
    
    mov ah,1h 
    int 21h   
    mov bl,al
    
    ;higher msg print 
    lea dx,higher
    mov ah,9h
    int 21h
    
    add bl,32 
    mov dl,bl
    mov ah,2h 
    int 21h
    jmp exit 
    
    exit : 
    mov ah,4ch 
    int 21h 
    
    main endp 

end main 