# LeetCode 728. Self Dividing Numbers
# int *selfDividingNumbers(int left, int right, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = left, esi = right, rdx = returnSize
# 逐个检查每个数字的每一位能否整除该数，收集所有自除数

    .text
    .globl  selfDividingNumbers
    .type   selfDividingNumbers, @function
selfDividingNumbers:
    pushq   %rbx
    pushq   %r12
    movq    %rdx, %rbx              # returnSize
    leaq    self_dividing_result(%rip), %r8
    xorl    %r11d, %r11d            # 结果个数
    movl    %edi, %ecx              # 当前数字
.Lsd_number_loop:
    cmpl    %esi, %ecx
    jg      .Lsd_done
    movl    %ecx, %r9d              # 还剩的位数
.Lsd_digit_loop:
    movl    %r9d, %eax
    xorl    %edx, %edx
    movl    $10, %r10d
    divl    %r10d
    movl    %eax, %r12d             # 剩余位数
    movl    %edx, %r10d             # 当前位
    testl   %r10d, %r10d
    jz      .Lsd_not_self           # 含 0 必不是自除数
    movl    %ecx, %eax
    xorl    %edx, %edx
    divl    %r10d
    testl   %edx, %edx
    jnz     .Lsd_not_self
    movl    %r12d, %r9d
    testl   %r9d, %r9d
    jnz     .Lsd_digit_loop
    movl    %ecx, (%r8,%r11,4)
    incl    %r11d
.Lsd_not_self:
    incl    %ecx
    jmp     .Lsd_number_loop
.Lsd_done:
    movl    %r11d, (%rbx)
    movq    %r8, %rax
    popq    %r12
    popq    %rbx
    ret
    .size   selfDividingNumbers, .-selfDividingNumbers

    .bss
    .align  4
self_dividing_result:
    .zero   40000

    .section .note.GNU-stack,"",@progbits