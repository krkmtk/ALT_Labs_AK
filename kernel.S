.syntax unified
.cpu cortex-m4
.thumb

// Додаємо цей рядок, щоб лінкувальник знав адресу стеку:
.equ _stack_start, 0x20020000

.global vtable_kernel
.global __kernel_reset__

.type vtable_kernel, %object
.type __kernel_reset__, %function

.section .interrupt_vector
vtable_kernel:
    .word _stack_start
    .word __kernel_reset__ + 1
    .size vtable_kernel, .-vtable_kernel

.section .rodata
    data: .asciz "kernel started!\n"
    final: .asciz "Result in r0: "

.section .text
__kernel_reset__:
    ldr r0, =data
    bl dbgput_line

    // --- ВАШ КОД РОЗРАХУНКУ З ЛАБИ 2 ---
    mov r1, #20
    mov r2, #21
    add r3, r1, r2    // r3 = 41 (приклад)
    // -----------------------------------

    mov r4, r3              // Тимчасово ховаємо результат у R4 (або з якого регістра ви його забираєте)

    ldr r0, =final          // Виводимо рядок "Result in r0: "
    bl dbgput

    mov r0, r4              // Обов'язково кладемо результат у R0 для функції виводу
    bl dbgput_num           // Виводимо число у консоль

end:
    b end
