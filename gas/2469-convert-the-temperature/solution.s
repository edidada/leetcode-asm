# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2469. Convert the Temperature
    # double *convertTemperature(double celsius, int *returnSize)
    # K = C + 273.15，F = C * 1.80 + 32.00，直接返回长度为 2 的数组。
    #
    # System V AMD64 ABI: xmm0 = celsius, rdi = returnSize
    .data
    .balign 8
ct_k:
    .double 273.15
ct_a:
    .double 1.80
ct_b:
    .double 32.00
    .bss
    .balign 8
ct_out:
    .zero 2 * 8
    .text
    .globl convertTemperature
convertTemperature:
    movsd ct_k(%rip), %xmm1
    addsd %xmm0, %xmm1  # kelvin
    movsd ct_a(%rip), %xmm2
    mulsd %xmm0, %xmm2
    addsd ct_b(%rip), %xmm2  # fahrenheit
    movsd %xmm1, ct_out(%rip)
    movsd %xmm2, ct_out+8(%rip)
    movl $2, (%rdi)
    leaq ct_out(%rip), %rax
    ret
    .section .note.GNU-stack,"",@progbits

