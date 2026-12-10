# LeetCode 1561. Maximum Number of Coins You Can Get
# int maxCoins(int *piles, int pilesSize)
# 把牌堆从小到大排序，最小的 n/3 堆分给 Bob；剩下部分从 n/3 开始隔一个取一个，
# 就是每组三元组中的第二大值。用计数排序实现，值域为 1..10000。
#
# System V AMD64 ABI: rdi = piles, esi = pilesSize

    .text
    .globl  maxCoins
    .type   maxCoins, @function
maxCoins:
    pushq   %rbx
    leaq    maxcoins_count(%rip), %r8
    xorl    %ecx, %ecx
.Lmc_zero:
    cmpl    $10001, %ecx
    jge     .Lmc_count_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lmc_zero

.Lmc_count_init:
    xorl    %ecx, %ecx
.Lmc_count:
    cmpl    %esi, %ecx
    jge     .Lmc_threshold
    movl    (%rdi,%rcx,4), %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lmc_count

.Lmc_threshold:
    movl    %esi, %eax
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx
    movl    %eax, %r11d             # threshold = n / 3
    xorl    %ecx, %ecx              # 当前值
    xorl    %r9d, %r9d              # 全局位置
    xorl    %r10d, %r10d            # 答案
.Lmc_walk:
    cmpl    $10001, %ecx
    jge     .Lmc_done
    movl    (%r8,%rcx,4), %ebx
    testl   %ebx, %ebx
    jz      .Lmc_next_value
.Lmc_repeat:
    cmpl    %r11d, %r9d
    jl      .Lmc_skip
    movl    %r9d, %eax
    subl    %r11d, %eax
    testl   $1, %eax
    jnz     .Lmc_skip
    addl    %ecx, %r10d
.Lmc_skip:
    incl    %r9d
    decl    %ebx
    jnz     .Lmc_repeat
.Lmc_next_value:
    incl    %ecx
    jmp     .Lmc_walk

.Lmc_done:
    movl    %r10d, %eax
    popq    %rbx
    ret
    .size   maxCoins, .-maxCoins

    .bss
    .align  4
maxcoins_count:
    .zero   40004

    .section .note.GNU-stack,"",@progbits