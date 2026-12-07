; LeetCode 50. Pow(x, n)
; double myPow(double x, int n)
; 指数取绝对值（64 位）后做二进制快速幂。
;
; System V AMD64 ABI: xmm0 = x, edi = n

default rel

section .data
align 8
pow_one:
    dq 1.0

section .text
global myPow
myPow:
    movsxd  rax, edi
    test    rax, rax
    jns     .positive
    neg     rax
    movsd   xmm1, qword [rel pow_one]
    divsd   xmm1, xmm0
    movsd   xmm0, xmm1
.positive:
    movsd   xmm2, qword [rel pow_one]
.pow:
    test    rax, rax
    jz      .done
    test    al, 1
    jz      .square
    mulsd   xmm2, xmm0
.square:
    mulsd   xmm0, xmm0
    shr     rax, 1
    jmp     .pow
.done:
    movsd   xmm0, xmm2
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
