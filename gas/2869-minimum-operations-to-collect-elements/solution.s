# LeetCode 2869. Minimum Operations to Collect Elements
# int minOperationsCollect(int *nums, int numsSize, int k)
# 操作只能从数组末尾取元素，因此从后往前扫描，直到 1..k 都出现过。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  minOperationsCollect
    .type   minOperationsCollect, @function
minOperationsCollect:
    leaq    collect_seen(%rip), %r8
    xorl    %ecx, %ecx
.Lmc_zero:
    cmpl    %edx, %ecx
    jg      .Lmc_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lmc_zero

.Lmc_init:
    xorl    %eax, %eax              # 操作次数
    xorl    %r9d, %r9d              # 已收集个数
    movl    %esi, %ecx
    decl    %ecx                    # 从末尾开始

.Lmc_loop:
    testl   %ecx, %ecx
    js      .Lmc_done
    incl    %eax
    movl    (%rdi,%rcx,4), %r10d
    cmpl    $1, %r10d
    jl      .Lmc_next
    cmpl    %edx, %r10d
    jg      .Lmc_next               # 不在 1..k 中
    cmpl    $0, (%r8,%r10,4)
    jne     .Lmc_next
    movl    $1, (%r8,%r10,4)
    incl    %r9d
    cmpl    %edx, %r9d
    jge     .Lmc_done
.Lmc_next:
    decl    %ecx
    jmp     .Lmc_loop

.Lmc_done:
    ret
    .size   minOperationsCollect, .-minOperationsCollect

    .bss
    .align  4
collect_seen:
    .zero   256

    .section .note.GNU-stack,"",@progbits