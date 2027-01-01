;Number comparism for largest number       
;enter three numbers : 8,3,5
; largest number: 8
.model small 
.stack 100h 
.data 

number db 13,10,"Enter Three Numbers : $"
print db 13,10,"Largest Numbers : $"
.code 


main proc 
   mov ax,@data 
   mov ds,ax 
   
   lea dx,number 
   mov ah,9h 
   int 21h 
   
   mov ah,1h 
   int 21h 
   mov bl,al 
   
   mov ah,1h 
   int 21h 
   mov bh,al
   
   mov ah,1h 
   int 21h 
   mov cl,al 
    
   lea dx,print 
   mov ah,9h 
   int 21h 
   
   ;comp between 1st num and 2nd num  
   cmp bl,bh
   jge large1 
   large2: 
   cmp bh,cl
   jge large3 
   mov dl,cl
   mov ah,2h 
   int 21h 
   jmp exit 
   
   large1:  
   mov dl,bl
   mov ah,2h
   int 21h  
   jmp exit
   
   large3:
   mov dl,bh
   mov ah,2h
   int 21h 
   jmp exit
   
   exit:
   mov ah,4ch 
   int 21h 
   
   main endp 
end main 
   
   

  