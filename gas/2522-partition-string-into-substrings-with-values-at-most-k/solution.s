# LeetCode 2522. Partition String Into Substrings With Values at Most K
# int minimumPartition(char *s, int k)
# 贪心：从左到右尽可能延长当前子串，直到再加入一位就会超过 k。
# 若某一位数字本身就大于 k，则无解，返回 -1。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

    .text
    .globl  minimumPartition
    .type   minimumPartition, @function
minimumPartition:
    movl    %esi, %esi              # 清除高 32 位
    xorl    %eax, %eax              # number of completed chunks
    xorl    %ecx, %ecx              # index
    xorl    %r8d, %r8d              # current numeric value

.Lmp_loop:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lmp_done
    subl    $48, %edx               # '0'
    cmpl    %esi, %edx
    jg      .Lmp_fail
    imulq   $10, %r8, %r8
    addq    %rdx, %r8
    cmpq    %rsi, %r8
    jle     .Lmp_next
    incl    %eax                    # 开始新的子串
    movq    %rdx, %r8
.Lmp_next:
    incl    %ecx
    jmp     .Lmp_loop

.Lmp_done:
    testl   %ecx, %ecx
    jz      .Lmp_ret
    incl    %eax
.Lmp_ret:
    ret
.Lmp_fail:
    movl    $-1, %eax
    ret
    .size   minimumPartition, .-minimumPartition

    .section .note.GNU-stack,"",@progbits