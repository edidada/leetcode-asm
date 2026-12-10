# LeetCode 633. Sum of Square Numbers
# bool judgeSquareSum(int c)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = c, 返回值 al
# 双指针：a 从 0、b 从 floor(sqrt(c)) 出发，平方和用 64 位比较

    .text
    .globl  judgeSquareSum
    .type   judgeSquareSum, @function
judgeSquareSum:
    movl    %edi, %r9d              # c（零扩展）
    xorl    %r8d, %r8d              # b
.Ljss_find_sqrt:
    leal    1(%r8), %eax
    movq    %rax, %rdx
    imulq   %rax, %rdx
    cmpq    %r9, %rdx
    jg      .Ljss_search
    incl    %r8d
    jmp     .Ljss_find_sqrt
.Ljss_search:
    xorl    %ecx, %ecx              # a = 0
.Ljss_loop:
    cmpl    %r8d, %ecx
    jg      .Ljss_false
    movl    %ecx, %eax
    imulq   %rax, %rax
    movl    %r8d, %edx
    imulq   %rdx, %rdx
    addq    %rdx, %rax
    cmpq    %r9, %rax
    je      .Ljss_true
    jl      .Ljss_inc_a
    decl    %r8d
    jmp     .Ljss_loop
.Ljss_inc_a:
    incl    %ecx
    jmp     .Ljss_loop
.Ljss_true:
    movl    $1, %eax
    ret
.Ljss_false:
    xorl    %eax, %eax
    ret
    .size   judgeSquareSum, .-judgeSquareSum

    .section .note.GNU-stack,"",@progbits