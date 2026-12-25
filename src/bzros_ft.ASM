; BzrOS version 1.3.0
; File table
; Released into the public domain under CC0

db 0x02
db 'S'
dw 'KR'
dw 0x0004
dw 0x0002
dw 'CM'
dw 0x0006
dw 0x0002
dw 'HL'
dw 0x0008
dw 0x0001
dw 0x0000

times 1024 - ($ - $$) db 0