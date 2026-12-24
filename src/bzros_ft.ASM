; BzrOS version 1.2.1
; File table
; Released into the public domain under CC0

db 'S'
dw 'KR'
db 0x04
db 0x02
dw 'CM'
db 0x06
db 0x02
dw 'HL'
db 0x08
db 0x01
dw 0x0000

times 1024 - ($ - $$) db 0