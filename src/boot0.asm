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

.print:
    lodsb                 ; AL = [DS:SI], SI++
    test al, al
    jz .halt
    mov ah, 0x0e          ; BIOS teletype output
    xor bh, bh            ; page 0
    int 0x10
    jmp .print

.halt:
    cli
    hlt
    jmp .halt

message db "Make Paracin Great Again (Nikad nije bio great al jbg)", 0

times 510 - ($ - $$) db 0
dw 0xaa55