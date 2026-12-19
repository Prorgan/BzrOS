; BzrOS version 1.0.0
; Kernel
; Released into the public domain under CC0

use16

cmd:
mov dl,0
xor si,si
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h

mov ax,0000h
mov es,ax
mov bx,8000h
mov ch,0
mov cl,02h
mov dh,0
mov al,01h
mov ah,02h
int 13h
jc errf

mov di,'K'
call lfile
mov bx,8200h
mov ch,0
mov dh,0
mov ah,02h
int 13h
jc errf

mov bx,8000h
mov si,bx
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
xor ax, ax
int 16h
mov ah,0x0e
int 10h
cmp al,0Dh
jz end_i
movzx di,al
jmp inpt
end_i:
ret

ld:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,':'
int 10h

call dfun
mov ax,0000h
mov es,ax
mov bx,8000h
mov ch,0
mov cl,02h
mov dh,0
mov al,01h
mov ah,02h
int 13h
jc errf
call sfn
call lfile
cmp di,00h
jz errs

mov bx,8800h
mov ch,0
mov dh,0
mov ah,02h
int 13h
jc errf
jmp 0000:8800h

ver:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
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
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,'1'
int 10h
mov al,'.'
int 10h
mov al,'0'
int 10h
mov al,'.'
int 10h
mov al,'0'
int 10h
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,'C'
int 10h
mov al,'C'
int 10h
mov al,'0'
int 10h
jmp cmd

cls:
mov ax,0002h
int 10h
jmp cmd

lf:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
call dfun
mov ax,0000h
mov es,ax
mov bx,8000h
mov ch,0
mov cl,02h
mov dh,0
mov al,01h
mov ah,02h
int 13h
jc errf
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
xor si,si
mov bx,8000h
mov si,bx
inc si
rfta:
lodsb
cmp al,00h
jz cmd
mov ah,0x0e
int 10h
add si,2
jmp rfta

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

rst:
mov ax,0002h
int 10h
int 19h

dfun:
xor ax, ax
int 16h
mov ah,0x0e
int 10h
cmp al,'h'
jz hdd
sub al,0x30
mov dl,al
jmp end_df
hdd:
mov dl,80h
jmp end_df
end_df:
ret

sfn:
xor ax, ax
int 16h
mov ah,0x0e
int 10h
movzx di,al
ret

lfile:
mov bx,8000h
xor si,si
mov si,bx
inc si
rft:
lodsb
cmp al,00h
jz err_f
xor ah,ah
cmp ax,di
jz load_f
add si,2
jmp rft
load_f:
lodsb
mov cl,al
mov ax,0000h
mov es,ax
lodsb
ret

err_f:
mov ah,0x0e
mov al,0x0A
int 10h
mov al,0x0D
int 10h
mov al,'?'
int 10h
mov di,00h
ret

jmp $
