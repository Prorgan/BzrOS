; BzrOS version 1.4.0
; Kernel
; Released into the public domain under CC0

use16

jmp ck
nop
db 'BzrOS 1.4.0 CC0'
db 0x00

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
cmp si,0x0E
jz ck_gdp
cmp si,0x0F
jz ck_dfl
cmp si,0x11
jz ck_uft
cmp si,0x13
jz ndl
cmp si,0x14
jz ck_rc
cmp si,0x15
jz ck_zhzc
jmp sts

sts:
cmp si,0xFF
jz htp
jmp err_lci

htp:
mov bx,0x7C00
mov si,bx
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
add si,4
htp_p:
lodsb
cmp al,0x00
jz lci
int 10h
jmp htp_p

lci:
xor si,si
call rsft
cmp di,01h
jz err_lci
mov di,'CM'
call lfile
cmp di,02h
jz err_lci
call zhzc
mov bx,8A00h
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

zhzc:
mov ch,0
mov dh,0
ret

ld:
mov bx,9000h
mov ah,02h
int 13h
jc erro
xor di,di
ret

rc:
mov bx,9000h
mov ah,03h
int 13h
jc erro
xor di,di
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
call zhzc
mov bx,8000h
mov cl,02h
mov al,01h
mov ah,02h
int 13h
jc erro
mov si,bx
mov ax,0000h
mov es,ax
lodsb
call zhzc
mov bx,8000h
mov cl,02h
mov ah,02h
int 13h
jc erro
xor di,di
ret

uft:
mov bx,8000h
mov si,bx
mov ax,0000h
mov es,ax
lodsb
call zhzc
mov bx,8000h
mov cl,02h
mov ah,03h
int 13h
jc erro
xor di,di
ret

ck_zhzc:
call zhzc
retf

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
xor si,si
retf

ck_lfile:
call lfile
retf

ck_gdp:
call gdp
retf

ck_rc:
call rc
retf

gdp:
xor di,di
mov es,di
mov ah,08h
int 13h
jc erro
xor di,di
ret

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

ck_dfl:
call dfl
retf

ck_uft:
call uft
xor si,si
retf

tm:
mov ah,02h
int 1Ah
jc erro
xor di,di
ret

dte:
mov ah,04h
int 1Ah
jc erro
xor di,di
ret

lfile:
mov bx,8000h
xor si,si
mov si,bx
add si,2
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
add si,4
jmp rft
load_f:
xor ah,ah
xor cx,cx
lodsb
mov cl,al
lodsb
mov ch,al
mov ax,0000h
mov es,ax
lodsb
mov bl,al
lodsb
mov ah,al
mov al,bl
xor bx,bx
xor di,di
ret

dfl:
mov bx,8000h
xor si,si
mov si,bx
add si,2
rftd:
lodsb
mov cl,al
lodsb
mov ah,al
mov al,cl
cmp ax,0x0000
jz err_f
cmp ax,0xFFFF
jz nextd
cmp ax,di
jz del_f
nextd:
add si,4
jmp rftd
del_f:
xor cl,cl
sub si,2
mov byte [si],0xFF
inc si
mov byte [si],0xFF
xor bx,bx
xor di,di
ret

ndl:
mov bx,8000h
xor si,si
mov si,bx
inc si
mov ax,di
xor ah,ah
mov byte [si],al
xor bx,bx
xor di,di
retf

err_f:
xor di,di
mov di,02h
ret

frz:
cli
jmp $

times 1024 - ($ - $$) db 0

