.model small
.stack 100h
.data
n1 db 2
n2 db 3
n3 db 0
msg1 db "number 1: $"
msg2 db "number 2: $"
msg3 db "Addition of  num1 and num2 : $"
msg4 db "Subraction of num2 and num1 : $"
msg5 db "Mutliplication of num1 and num2 : $"
msg6 db "Division of num2 and num1 : $"

.code
mov ax,@data
mov ds,ax

;print the msg1
mov dx,offset msg1
mov ah,09h
int 21h

;print the n1
mov dl,n1
add dl,48
mov ah,02h
int 21h

;next line
mov dl,10
mov ah,02h
int 21h

;prrint the msg2
mov dx,offset msg2
mov ah,09h
int 21h

;print the n2
mov dl,n2
add dl,48
mov ah,02h
int 21h

;next line
mov dl,10
mov ah,02h
int 21h

;print the msg3
mov dx,offset msg3
mov ah,09h
int 21h

;add n1 and n2
mov dl,n1
add dl,n2
add dl,48
mov ah,02h
int 21h

;next line
mov dl,10
mov ah,02h
int 21h

;print msg4
mov dx,offset msg4
mov ah,09h
int 21h

;subract n1 from n2
mov dl,n2
sub dl,n1
add dl,48
mov ah,02h
int 21h

;next line
mov dl,10
mov ah,02h
int 21h

;print msg5
mov dx,offset msg5
mov ah,09h
int 21h

;muliplicaton n1*n2
mov al,n1
mul n2
mov dl,al
add dl,48
mov ah,02h
int 21h

;next line
mov dl,10
mov ah,02h
int 21h

;print msg6
mov dx,offset msg6
mov ah,09h
int 21h

;n2 devide by n1
mov ah,00
mov al,n2
div n1
mov n3,ah
mov dl,al
add dl,48
mov ah,02h
int 21h

mov ax,4c00h
int 21h
 end


