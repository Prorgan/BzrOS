; BzrOS version 1.4.0
; Command interface
; Released into the public domain under CC0

use16

cmd:
mov sp,0x7C00
xor si,si
xor di,di
xor cl,cl
xor ax,ax
mov ds,ax
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h

call nsd

mov si,04h
call 0000:8600h
cmp di,01h
jz errf

mov bx,8000h
mov si,bx
inc si
lodsb

mov ah,0x0e
int 10h
mov al,'>'
int 10h
call inpt
cmp di,'r'
jz rst
cmp di,'v'
jz ver
cmp di,'l'
jz ld
cmp di,'c'
jz cls
cmp di,'f'
jz lf
cmp di,'t'
jz time
cmp di,'d'
jz date
cmp di,'g'
jz grph
cmp di,'e'
jz e_ndl
cmp di,'z'
jz delfile
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov ah,0x0e
mov al,'E'
int 10h
mov al,'C'
int 10h
jmp cmd

inpt:
xor ax,ax
int 16h
mov ah,0x0e
int 10h
cmp al,0Dh
jz end_i
movzx di,al
jmp inpt
end_i:
ret

time:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov si,08h
call 0000:8600h
cmp di,01h
jz errs
mov al,ch
shr al,4h
add al,30h
mov ah,0x0e
int 10h
mov al,ch
and al,0Fh
add al,30h
int 10h
mov al,':'
int 10h
mov al,cl
shr al,4h
add al,30h
int 10h
mov al,cl
and al,0Fh
add al,30h
int 10h
jmp cmd

date:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov si,0Ah
call 0000:8600h
cmp di,01h
jz errs
mov al,dl
shr al,4h
add al,30h
mov ah,0x0e
int 10h
mov al,dl
and al,0Fh
add al,30h
int 10h
mov al,'.'
int 10h
mov al,dh
shr al,4h
add al,30h
mov ah,0x0e
int 10h
mov al,dh
and al,0Fh
add al,30h
int 10h
mov al,'.'
int 10h
mov al,ch
shr al,4h
add al,30h
mov ah,0x0e
int 10h
mov al,ch
and al,0Fh
add al,30h
int 10h
mov al,cl
shr al,4h
add al,30h
mov ah,0x0e
int 10h
mov al,cl
and al,0Fh
add al,30h
int 10h
jmp cmd

delfile:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,':'
int 10h
call sd
mov si,04h
call 0000:8600h
cmp di,01h
jz errs
call sfn
mov si,0Fh
call 0000:8600h
cmp di,02h
jz errfl
mov si,11h
call 0000:8600h
cmp di,01h
jz errs
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,'O'
int 10h
mov al,'K'
int 10h
jmp cmd

ld:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,':'
int 10h
call sd
mov si,04h
call 0000:8600h
cmp di,01h
jz errs
call sfn
mov si,01h
call 0000:8600h
cmp di,01h
jz errs
cmp di,02h
jz errfl
mov si,15h
call 0000:8600h
mov si,03h
call 0000:8600h
cmp di,01h
jz errs
jmp cmd

cls:
mov si,06h
call 0000:8600h
jmp cmd

grph:
mov si,0Bh
call 0000:8600h
jmp cmd

ver:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov bx,8600h
mov si,bx
add si,3
prnt:
lodsb
cmp al,0x00
jz cmd
mov ah,0x0e
int 10h
jmp prnt

lf:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
call sd
mov si,04h
call 0000:8600h
cmp di,01h
jz errs
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
xor si,si
mov bx,8000h
mov si,bx
inc si
lodsb
mov ah,0x0e
int 10h
mov al,0x0A
int 10h
mov al,0x0D
int 10h
rfta:
lodsb
mov cl,al
lodsb
mov ah,al
mov al,cl
cmp ax,0x0000
jz cmd
cmp ax,0xFFFF
jz nextlf
mov cl,ah
mov ah,0x0e
int 10h
mov al,cl
mov ah,0x0e
int 10h
mov al,0x0A
int 10h
mov al,0x0D
int 10h
nextlf:
add si,4
jmp rfta

e_ndl:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,':'
int 10h
call sd
mov si,04h
call 0000:8600h
cmp di,01h
jz errs
xor ax,ax
int 16h
mov ah,0x0e
int 10h
movzx di,al
mov si,13h
call 0000:8600h
mov si,11h
call 0000:8600h
cmp di,01h
jz errs
jmp cmd

rst:
mov si,02h
call 0000:8600h

errs:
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
jmp cmd

errf:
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

errfl:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,'?'
int 10h
jmp cmd

nsd:
mov bx,0x7C00
mov si,bx
add si,3
lodsb
mov dl,al
ret

sd:
xor ax,ax
int 16h
mov ah,0x0e
int 10h
cmp al,'h'
jz hdd
sub al,0x30
mov dl,al
jmp end_sd
hdd:
mov dl,80h
jmp end_sd
end_sd:
ret

sfn:
xor ax,ax
int 16h
mov ah,0x0e
int 10h
mov cl,al
xor ah,ah
int 16h
mov ah,0x0e
int 10h
mov ah,al
mov al,cl
mov di,ax
xor cl,cl
ret

times 1024 - ($ - $$) db 0


