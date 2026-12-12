; LeetCode 29. Divide Two Integers
; int divide(int dividend, int divisor)
;
; 取两个操作数的绝对值放进 64 位寄存器（这样 INT_MIN 也不会溢出），
; 用「b << 31 逐步右移」的移位减法贪心求商，再按符号还原；
; 正数结果超过 INT_MAX 时钳制为 INT_MAX（即 INT_MIN / -1 的情形）。
;
; System V AMD64 ABI: edi = dividend, esi = divisor

default rel

section .text

global divide
divide:
    mov     r8d, edi                ; 符号 = dividend ^ divisor
    xor     r8d, esi

    movsxd  rax, edi                ; a = |dividend|
    test    rax, rax
    jns     .a_ok
    neg     rax
.a_ok:
    movsxd  r10, esi                ; b = |divisor|
    test    r10, r10
    jns     .b_ok
    neg     r10
.b_ok:

    mov     r11, rax                ; 余数
    xor     r9d, r9d                ; 商
    mov     rdx, r10
    shl     rdx, 31                 ; cur = b << 31
    mov     ecx, 31
.shift:
    cmp     r11, rdx
    jb      .skip
    sub     r11, rdx
    mov     rax, 1
    shl     rax, cl
    or      r9, rax
.skip:
    shr     rdx, 1
    dec     ecx
    jns     .shift

    test    r8d, r8d
    js      .negative
    cmp     r9, 2147483647          ; 只有正数结果需要钳制（INT_MIN / -1）
    jle     .ret
    mov     r9d, 2147483647
    jmp     .ret
.negative:
    neg     r9                      ; |q| <= 2^31，负数不会越界
.ret:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
