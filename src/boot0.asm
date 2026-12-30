[bits 16]
[org 0x7c00]

start:
    cli
    jmp 0x0000:cannon
cannon:
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00

    sti
    cld

    mov si, message

times 510 - ($ - $$) db 0
dw 0xaa55