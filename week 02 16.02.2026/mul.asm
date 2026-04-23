.model small	
.stack 100h

.data
n1 db 4
n2 db 2

.code
start:
mov ax,@data	
mov ds,ax

mov al,n1	;al=5	
mul n2		;multiplication works on al register[al=5*2=10]
mov dl,al   ;want to add ascii value that's why move the value into dl register
add dl,48	
mov ah,02h	
int 21h

mov ax,4c00h
int 21h
end start