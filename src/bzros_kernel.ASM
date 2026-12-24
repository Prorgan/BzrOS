; BzrOS version 1.2.1
; Kernel
; Released into the public domain under CC0

use16

ck:
cmp si,0x01
jz ck_lfile
cmp si,0x02
jz rst
cmp si,0x03
jz ck_ld
cmp si,0x04
jz ck_rsft
cmp si,0x05
jz frz
cmp si,0x06
jz va
cmp si,0x07
jz vb
cmp si,0x08
jz ck_tm
cmp si,0x09
jz mem
cmp si,0x0A
jz ck_dte
cmp si,0x0B
jz vc
cmp si,0x0C
jz eqpm
cmp si,0x0D
jz port
jmp lci

lci:
call rsft
cmp di,01h
jz err_lci
mov di,'CM'
call lfile
cmp di,02h
jz err_lci
mov bx,8A00h
mov ch,0
mov dh,0
mov ah,02h
int 13h
jc err_lci
jmp 0000:8A00h

err_lci:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,'E'
int 10h
mov ah,10h
int 16h
jmp rst

ld:
mov bx,9000h
mov ch,0
mov dh,0
mov ah,02h
int 13h
jc erro
xor di,di
mov di,00h
ret

erro:
xor di,di
mov di,01h
ret

rst:
mov ax,0002h
int 10h
int 19h

rsft:
mov ax,0000h
mov es,ax
mov bx,8000h
mov ch,0
mov cl,02h
mov dh,0
mov al,02h
mov ah,02h
int 13h
jc erro
xor di,di
mov di,00h
ret

ck_ld:
call ld
cmp di,01h
jz nld
mov sp,0x7C00
jmp 0000:9000h

nld:
retf

ck_rsft:
call rsft
retf

ck_lfile:
call lfile
retf

va:
mov ax,0002h
int 10h
retf

vb:
mov ax,0003h
int 10h
retf

vc:
mov ax,0013h
int 10h
retf

mem:
int 12h
retf

eqpm:
int 11h
retf

port:
mov ax,di
mov dx,0000h
int 14h
retf

ck_tm:
call tm
retf

ck_dte:
call dte
retf

tm:
mov ah,02h
int 1Ah
jc erro
ret

dte:
mov ah,04h
int 1Ah
jc erro
ret

lfile:
mov bx,8000h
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
jz err_f
cmp ax,0xFFFF
jz next
cmp ax,di
jz load_f
next:
add si,2
jmp rft
load_f:
xor ah,ah
lodsb
mov cl,al
mov ax,0000h
mov es,ax
lodsb
xor di,di
mov di,00h
ret

err_f:
xor di,di
mov di,02h
ret

frz:
cli
jmp $

nop
db 'BzrOS 1.2.1 CC0'

times 1024 - ($ - $$) db 0

