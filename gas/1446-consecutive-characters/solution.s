# LeetCode 1446. Consecutive Characters
# int maxPower(char *s)
# 顺序扫描字符串，维护当前连续相同字符的长度和最大值。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  maxPower
    .type   maxPower, @function
maxPower:
    xorl    %eax, %eax              # best
    xorl    %r8d, %r8d              # current run length
    xorl    %ecx, %ecx              # i
    xorl    %r9d, %r9d              # previous char

.Lmp_loop:
    movzbl  (%rdi,%rcx), %r10d
    testl   %r10d, %r10d
    jz      .Lmp_done
    cmpl    %r9d, %r10d
    jne     .Lmp_reset
    incl    %r8d
    jmp     .Lmp_update
.Lmp_reset:
    movl    $1, %r8d

.Lmp_update:
    movl    %r10d, %r9d
    cmpl    %eax, %r8d
    jle     .Lmp_next
    movl    %r8d, %eax
.Lmp_next:
    incl    %ecx
    jmp     .Lmp_loop

.Lmp_done:
    ret
    .size   maxPower, .-maxPower

    .section .note.GNU-stack,"",@progbits