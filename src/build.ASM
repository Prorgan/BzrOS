; BzrOS
; Build
; Released into the public domain under CC0

format binary as 'img'
macro align value { db value-1 - ($ + value-1) mod (value) dup 0 }
HEADS = 1
SPT = 5
Begin:
        file "bzros_boot.bin",512
        file "bzros_ft.bin"
        align 512
        file "bzros_kernel.bin"
        align 1024
        file "bzros_hw.bin"
        align 512