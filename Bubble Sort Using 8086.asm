org 100h  
mov cx,arrlen
outerloop:
push cx
mov si , 0
mov cx,arrlen
dec cx

innerloop:
mov al,arr[si]
mov bl,arr[si+1]
cmp al,bl
jae noswap
   mov arr[si],bl
   mov arr[si+1],al


noswap:inc si
loop innerloop

pop cx
loop outerloop
mov cx ,arrlen
mov si,0h

lop:
mov al,arr[si]
;sub ax,30h
mov ah,0eh
int 10h
inc si
inc si
loop lop

ret 
 arr db 5,2,6,1,5,9,4,6
 arrlen equ ($-offset arr)/2 
 sum db ?


