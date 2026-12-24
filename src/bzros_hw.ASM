; BzrOS version 1.2.1
; Hello World
; Released into the public domain under CC0

use16

mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,'H'
int 10h
mov al,'e'
int 10h
mov al,'l'
int 10h
mov al,'l'
int 10h
mov al,'o'
int 10h
mov al,' '
int 10h
mov al,'W'
int 10h
mov al,'o'
int 10h
mov al,'r'
int 10h
mov al,'l'
int 10h
mov al,'d'
int 10h
mov al,'!'
int 10h

xor si,si
jmp 0000:8A00h

times 512 - ($ - $$) db 0
