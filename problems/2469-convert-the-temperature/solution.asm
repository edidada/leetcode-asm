; LeetCode 2469. Convert the Temperature
; double *convertTemperature(double celsius, int *returnSize)
; K = C + 273.15，F = C * 1.80 + 32.00，直接返回长度为 2 的数组。
;
; System V AMD64 ABI: xmm0 = celsius, rdi = returnSize

default rel

section .data
align 8
ct_k:   dq 273.15
ct_a:   dq 1.80
ct_b:   dq 32.00

section .bss
align 8
ct_out: resq 2

section .text
global convertTemperature
convertTemperature:
    movsd   xmm1, [rel ct_k]
    addsd   xmm1, xmm0              ; kelvin
    movsd   xmm2, [rel ct_a]
    mulsd   xmm2, xmm0
    addsd   xmm2, [rel ct_b]        ; fahrenheit
    movsd   [rel ct_out], xmm1
    movsd   [rel ct_out + 8], xmm2
    mov     dword [rdi], 2
    lea     rax, [rel ct_out]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits