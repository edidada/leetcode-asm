# LeetCode 2145. Count the Hidden Sequences
# int numberOfArrays(int *differences, int differencesSize, int lower, int upper)
# 设隐藏数组首项为 x。前缀和范围是 [minP, maxP]，
# 则 x+minP 不小于 lower 且 x+maxP 不大于 upper，可选的 x 个数即为答案。
#
# System V AMD64 ABI: rdi = differences, esi = differencesSize,
#                     edx = lower, ecx = upper

    .text
    .globl  numberOfArrays
    .type   numberOfArrays, @function
numberOfArrays:
    xorl    %r8d, %r8d              # 当前前缀和
    xorl    %r9d, %r9d              # 最小前缀和
    xorl    %r10d, %r10d            # 最大前缀和
    xorl    %eax, %eax              # i

.Lna_loop:
    cmpl    %esi, %eax
    jge     .Lna_done
    movslq  (%rdi,%rax,4), %r11
    addq    %r11, %r8
    cmpq    %r9, %r8
    cmovl   %r8, %r9
    cmpq    %r10, %r8
    cmovg   %r8, %r10
    incl    %eax
    jmp     .Lna_loop

.Lna_done:
    movq    %r10, %rax
    subq    %r9, %rax               # span = maxP - minP
    movslq  %edx, %rdx              # lower
    movslq  %ecx, %rcx              # upper
    subq    %rdx, %rcx              # upper - lower
    subq    %rax, %rcx
    incq    %rcx                    # 可选的 x 个数
    xorl    %eax, %eax
    testq   %rcx, %rcx
    jle     .Lna_ret
    movl    %ecx, %eax
.Lna_ret:
    ret
    .size   numberOfArrays, .-numberOfArrays

    .section .note.GNU-stack,"",@progbits