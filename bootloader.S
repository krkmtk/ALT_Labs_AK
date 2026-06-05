.syntax unified
.cpu cortex-m4
.thumb

.global bootload
.section .rodata
    image: .incbin "kernel.bin"
    end_of_image:
    str_boot_start: .asciz "bootloader started\n"
    str_boot_end: .asciz "bootloader end\n"

.section .text
bootload:
    ldr r0, =str_boot_start
    bl dbgput_line

    ldr r1, =image           // Початок програми у Flash
    ldr r6, =end_of_image    // Кінець програми у Flash
    ldr r2, =_ram_start      // Початок RAM

    // Обчислюємо розмір програми (різницю адрес)
    subs r5, r6, r1          // R5 = розмір програми в байтах (регістр зсуву)

copy_loop:
    subs r5, r5, #4          // Декрементуємо зсув на 4 байти

    ldr r3, [r1, r5]         // LDR з регістровим зсувом (Адреса = R1 + R5)
    str r3, [r2, r5]         // STR з регістровим зсувом (Адреса = R2 + R5)

    cmp r5, #0               // Перевіряємо, чи дійшли до початку
    bgt copy_loop            // Якщо R5 > 0, продовжуємо цикл

    ldr r0, =str_boot_end
    bl dbgput_line

    ldr lr, =bootload_end
    add lr, #1
    ldr r2, =_ram_start

    add r2, #4               // Переходимо до __kernel_reset__
    ldr r0, [r2]
    bx r0                    // Стрибок на ядро

bootload_end:
    b bootload_end
