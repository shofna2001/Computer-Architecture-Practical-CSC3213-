.model small
.stack 100h
.data
msg db "hello $"    ;;variable name msg and add value hello
.code      ;; from here code segment start
start:
mov ax,@data   ;;move the datas into ax register
mov ds,ax   ;; move the data segment register

mov dx,offset msg
mov ah,09h  ;; string function
int 21h    ;;print

mov ax,4c00h
int 21h
end start
