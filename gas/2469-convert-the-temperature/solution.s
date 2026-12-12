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
    .quad 273.15
ct_a:
    .quad 1.80
ct_b:
    .quad 32.00
    .bss
    .balign 8
ct_out:
    .zero 2 * 8
    .text
    .globl convertTemperature
convertTemperature:
    movsl xmm1, [rel ct_k]
    addsd $xmm0, $xmm1  # kelvin
    movsl xmm2, [rel ct_a]
    mulsd $xmm0, $xmm2
    addsd ct_b(%rip), $xmm2  # fahrenheit
    movsl [rel ct_out], xmm1
    movsl [rel ct_out + 8], xmm2
    movl $2, (%rdi)
    leaq ct_out(%rip), %rax
    ret
    .section .note.GNU-stack,"",@progbits

