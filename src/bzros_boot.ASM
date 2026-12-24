; BzrOS version 1.2.1
; Boot Loader
; Released into the public domain under CC0

org 0x7c00
use16

jmp start
nop
db 'BzrOS'
db 0x00

start:

cli
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7C00
sti

mov ax,0002h
int 10h

mov ah,0x0e
mov al,'B'
int 10h
mov al,'z'
int 10h
mov al,'r'
int 10h
mov al,'O'
int 10h
mov al,'S'
int 10h

mov ax,0000h
mov es,ax
mov bx,8000h
mov ch,0
mov cl,02h
mov dh,0
mov al,02h
mov ah,02h
int 13h
jc error

xor si,si
mov si,bx
inc si
rft:
lodsb
mov cl,al
lodsb
mov ah,al
mov al,cl
cmp ax,0x0000
jz error
cmp ax,0xFFFF
jz next
cmp ax,'KR'
jz load_k
next:
add si,2
jmp rft

load_k:
lodsb
mov cl,al
mov ax,0000h
mov es,ax
lodsb
mov bx,8600h
mov ch,0
mov dh,0
mov ah,02h
int 13h
jc error
xor si,si
jmp 0000:8600h

error:

mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,'E'
int 10h
mov al,'R'
int 10h
mov al,'R'
int 10h
mov ah,10h
int 16h
jmp rst

rst:
mov ax,0002h
int 10h
int 19h

times 510 - ($ - $$) db 0
db 0x55,0xAA