nasm -f bin src/boot0.asm -o bootloader.bin
qemu-system-x86_64 -drive format=raw,file=bootloader.bin