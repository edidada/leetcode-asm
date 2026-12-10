# LeetCode 1759. Count Number of Homogenous Substrings
# int countHomogenous(char *s)
# 对每个由相同字符组成的连续段，长度 L 的贡献是 L*(L+1)/2，累加时对 1e9+7 取模。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  countHomogenous
    .type   countHomogenous, @function
countHomogenous:
    xorl    %r8d, %r8d              # result
    xorl    %ecx, %ecx              # i

.Lch_loop:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lch_done
    xorl    %edx, %edx              # run length

.Lch_run:
    movb    (%rdi,%rcx), %r9b
    cmpb    %al, %r9b
    jne     .Lch_end_run
    incl    %edx
    incl    %ecx
    jmp     .Lch_run

.Lch_end_run:
    movl    %edx, %eax
    incl    %eax
    imulq   %rdx, %rax              # L * (L + 1)
    shrq    $1, %rax
    addq    %rax, %r8
    movq    $1000000007, %r10
    movq    %r8, %rax
    xorl    %edx, %edx
    divq    %r10
    movq    %rdx, %r8
    jmp     .Lch_loop

.Lch_done:
    movl    %r8d, %eax
    ret
    .size   countHomogenous, .-countHomogenous

    .section .note.GNU-stack,"",@progbits