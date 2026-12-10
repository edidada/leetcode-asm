# LeetCode 645. Set Mismatch
# int *findErrorNums(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, rdx = returnSize
# 统计 1..n 出现次数，出现两次的是重复值、出现零次的是缺失值

    .text
    .globl  findErrorNums
    .type   findErrorNums, @function
findErrorNums:
    movq    %rdx, %r10              # returnSize
    leaq    mismatch_counts(%rip), %r8
    xorl    %eax, %eax
.Lfe_zero:
    cmpl    %esi, %eax
    jg      .Lfe_count
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lfe_zero
.Lfe_count:
    xorl    %eax, %eax
.Lfe_count_loop:
    cmpl    %esi, %eax
    jge     .Lfe_scan
    movl    (%rdi,%rax,4), %edx
    incl    (%r8,%rdx,4)
    incl    %eax
    jmp     .Lfe_count_loop
.Lfe_scan:
    leaq    mismatch_result(%rip), %r9
    xorl    %ecx, %ecx              # 重复值
    xorl    %edx, %edx              # 缺失值
    movl    $1, %eax
.Lfe_scan_loop:
    cmpl    %esi, %eax
    jg      .Lfe_done
    cmpl    $2, (%r8,%rax,4)
    jne     .Lfe_not_dup
    movl    %eax, %ecx
.Lfe_not_dup:
    cmpl    $0, (%r8,%rax,4)
    jne     .Lfe_next
    movl    %eax, %edx
.Lfe_next:
    incl    %eax
    jmp     .Lfe_scan_loop
.Lfe_done:
    movl    %ecx, (%r9)
    movl    %edx, 4(%r9)
    movl    $2, (%r10)
    movq    %r9, %rax
    ret
    .size   findErrorNums, .-findErrorNums

    .bss
    .align  4
mismatch_counts:
    .zero   40004
mismatch_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits