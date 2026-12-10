# LeetCode 1925. Count Square Sum Triples
# int countTriples(int n)
# 先建立 c 的平方到 c 的静态映射，再枚举 a、b，若 a^2+b^2 是完全平方数
# 且小于等于 n^2 则计数。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  countTriples
    .type   countTriples, @function
countTriples:
    leaq    count_triples_roots(%rip), %r8
    movl    %edi, %r9d
    imull   %r9d, %r9d              # n^2

    movl    $1, %ecx
.Lct_build:
    cmpl    %edi, %ecx
    jg      .Lct_loops
    movl    %ecx, %eax
    imull   %eax, %eax
    movl    %ecx, (%r8,%rax,4)
    incl    %ecx
    jmp     .Lct_build

.Lct_loops:
    xorl    %r11d, %r11d            # count = 0
    movl    $1, %r10d               # a = 1

.Lct_outer_a:
    cmpl    %edi, %r10d
    jg      .Lct_done
    movl    $1, %ecx                # b = 1

.Lct_inner_b:
    cmpl    %edi, %ecx
    jg      .Lct_next_a
    movl    %r10d, %eax
    imull   %eax, %eax
    movl    %ecx, %edx
    imull   %edx, %edx
    addl    %edx, %eax              # a^2 + b^2
    cmpl    %r9d, %eax
    jg      .Lct_next_b
    movl    (%r8,%rax,4), %edx
    testl   %edx, %edx
    jz      .Lct_next_b
    incl    %r11d

.Lct_next_b:
    incl    %ecx
    jmp     .Lct_inner_b

.Lct_next_a:
    incl    %r10d
    jmp     .Lct_outer_a

.Lct_done:
    movl    %r11d, %eax
    ret
    .size   countTriples, .-countTriples

    .bss
    .align  4
count_triples_roots:
    .zero   250004

    .section .note.GNU-stack,"",@progbits