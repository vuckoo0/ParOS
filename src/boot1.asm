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