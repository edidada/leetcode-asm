# LeetCode 2511. Maximum Enemy Forts That Can Be Captured
# int captureForts(int *forts, int fortsSize)
# 记录上一个非零堡垒的值与下标。当相邻两个非零堡垒分别为 1 和 -1 时，
# 它们之间连续的空堡垒（0）就是一次可捕获的数量，取最大值。
#
# System V AMD64 ABI: rdi = forts, esi = fortsSize, 返回值 eax

    .text
    .globl  captureForts
    .type   captureForts, @function
captureForts:
    xorl    %r8d, %r8d              # previous non-zero value (0 = 无)
    xorl    %r9d, %r9d              # previous non-zero index
    xorl    %eax, %eax              # best captured
    xorl    %ecx, %ecx              # index

.Lcf_loop:
    cmpl    %esi, %ecx
    jge     .Lcf_done
    movl    (%rdi,%rcx,4), %edx
    cmpl    $1, %edx
    je      .Lcf_non_zero
    cmpl    $-1, %edx
    jne     .Lcf_next

.Lcf_non_zero:
    movl    %r8d, %r10d
    addl    %edx, %r10d             # 1 + (-1) == 0 表示方向相反
    jne     .Lcf_update
    movl    %ecx, %r11d
    subl    %r9d, %r11d
    decl    %r11d                   # 中间 0 的数量
    cmpl    %eax, %r11d
    jle     .Lcf_update
    movl    %r11d, %eax

.Lcf_update:
    movl    %edx, %r8d
    movl    %ecx, %r9d

.Lcf_next:
    incl    %ecx
    jmp     .Lcf_loop

.Lcf_done:
    ret
    .size   captureForts, .-captureForts

    .section .note.GNU-stack,"",@progbits