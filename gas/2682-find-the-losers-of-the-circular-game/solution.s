# LeetCode 2682. Find the Losers of the Circular Game
# int *circularGameLosers(int n, int k, int *returnSize)
# 模拟传球：记录每个朋友是否拿到过球，直到球回到已访问的人。
# 最后收集从未拿到过球的朋友编号（1..n）。
#
# System V AMD64 ABI: edi = n, esi = k, rdx = returnSize

    .text
    .globl  circularGameLosers
    .type   circularGameLosers, @function
circularGameLosers:
    leaq    circular_seen(%rip), %r8
    leaq    circular_losers(%rip), %r9
    movl    %edi, %r10d             # n
    movq    %rdx, %r11              # returnSize

    xorl    %ecx, %ecx
.Lcg_zero:
    cmpl    %r10d, %ecx
    jge     .Lcg_start
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lcg_zero

.Lcg_start:
    movb    $1, (%r8)               # 朋友 1 已访问
    xorl    %edx, %edx              # pos = 0
    movl    $1, %ecx                # step = 1

.Lcg_loop:
    movl    %ecx, %eax
    imull   %esi, %eax              # step * k
    addl    %edx, %eax              # + pos
    xorl    %edx, %edx
    divl    %r10d                   # edx = (pos + step*k) % n

    cmpb    $0, (%r8,%rdx)
    jne     .Lcg_collect
    movb    $1, (%r8,%rdx)
    incl    %ecx
    jmp     .Lcg_loop

.Lcg_collect:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lcg_collect_loop:
    cmpl    %r10d, %ecx
    jge     .Lcg_done
    cmpb    $0, (%r8,%rcx)
    jne     .Lcg_skip
    leal    1(%rcx), %edx
    movl    %edx, (%r9,%rax,4)
    incl    %eax
.Lcg_skip:
    incl    %ecx
    jmp     .Lcg_collect_loop

.Lcg_done:
    movl    %eax, (%r11)
    movq    %r9, %rax
    ret
    .size   circularGameLosers, .-circularGameLosers

    .bss
circular_seen:
    .zero   64
    .align  4
circular_losers:
    .zero   256

    .section .note.GNU-stack,"",@progbits