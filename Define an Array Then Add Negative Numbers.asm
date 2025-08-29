Assignment: define an array that contains five 8-bit numbers and then add negative 
numbers only

  org 100h 
 mov cx , arrlen
 mov ax ,0
 mov si , 0
 l1:
 mov dx,arr[si]
 test dx,8000h
 je l3
 add ax,arr[si]
 l3:
 inc si
 inc si
 loop l1
 mov sum , ax       



ret



sum dw ?
arr dw 01h,02h,03h,04h,05h
arrlen equ ($-offset arr)/2
