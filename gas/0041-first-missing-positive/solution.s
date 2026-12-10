# LeetCode 41. First Missing Positive
# int firstMissingPositive(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 原地“值归位”交换后线性扫描第一个错位处

    .text
    .globl  firstMissingPositive
    .type   firstMissingPositive, @function
firstMissingPositive:
    xorl    %ecx, %ecx
.Lfm_loop:
    cmpl    %esi, %ecx
    jge     .Lfm_scan_setup
    movl    (%rdi,%rcx,4), %eax
    cmpl    $1, %eax                # 只处理 1..n
    jl      .Lfm_next
    cmpl    %esi, %eax
    jg      .Lfm_next
    movl    %eax, %r8d
    decl    %r8d                    # 目标下标
    movl    (%rdi,%r8,4), %r9d      # 目标位置原值
    cmpl    %eax, %r9d
    je      .Lfm_next
    movl    %eax, (%rdi,%r8,4)
    movl    %r9d, (%rdi,%rcx,4)
    jmp     .Lfm_loop
.Lfm_next:
    incl    %ecx
    jmp     .Lfm_loop
.Lfm_scan_setup:
    xorl    %ecx, %ecx
.Lfm_scan:
    cmpl    %esi, %ecx
    jge     .Lfm_full
    movl    %ecx, %r8d
    incl    %r8d                    # 期望值 i + 1
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jne     .Lfm_found
    incl    %ecx
    jmp     .Lfm_scan
.Lfm_found:
    movl    %ecx, %eax
    incl    %eax
    ret
.Lfm_full:
    movl    %esi, %eax
    incl    %eax
    ret
    .size   firstMissingPositive, .-firstMissingPositive

    .section .note.GNU-stack,"",@progbits