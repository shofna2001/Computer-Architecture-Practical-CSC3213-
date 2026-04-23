.model small
.stack 100h
.data
msg db "hello",10,"world $"  ;;10 for next line
.code
mov ax,@data
mov ds,ax

mov dx,offset msg
mov ah,09h
int 21h

mov ax,4c00h
int 21h
end