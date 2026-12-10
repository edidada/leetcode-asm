# LeetCode 2053. Kth Distinct String in an Array
# char *kthDistinct(char **arr, int arrSize, int k)
# 对每个字符串统计出现次数，返回第 k 个只出现一次的字符串；不存在则返回空串。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k, 返回值 rax

    .text
    .globl  kthDistinct
    .type   kthDistinct, @function
kthDistinct:
    pushq   %r12
    movl    %edx, %r10d             # k
    xorl    %r8d, %r8d              # i = 0

.Lkd_outer:
    cmpl    %esi, %r8d
    jge     .Lkd_not_found
    movq    (%rdi,%r8,8), %r11      # candidate = arr[i]
    xorl    %r9d, %r9d              # count = 0
    xorl    %ecx, %ecx              # j = 0

.Lkd_inner:
    cmpl    %esi, %ecx
    jge     .Lkd_counted
    movq    %r11, %rax
    movq    (%rdi,%rcx,8), %rdx

.Lkd_compare:
    movb    (%rax), %r12b
    cmpb    (%rdx), %r12b
    jne     .Lkd_next_j
    testb   %r12b, %r12b
    jz      .Lkd_equal
    incq    %rax
    incq    %rdx
    jmp     .Lkd_compare

.Lkd_equal:
    incl    %r9d

.Lkd_next_j:
    incl    %ecx
    jmp     .Lkd_inner

.Lkd_counted:
    cmpl    $1, %r9d
    jne     .Lkd_next_i
    decl    %r10d
    jz      .Lkd_found

.Lkd_next_i:
    incl    %r8d
    jmp     .Lkd_outer

.Lkd_found:
    movq    (%rdi,%r8,8), %rax
    popq    %r12
    ret

.Lkd_not_found:
    leaq    kth_distinct_empty(%rip), %rax
    popq    %r12
    ret
    .size   kthDistinct, .-kthDistinct

    .section .rodata
kth_distinct_empty:
    .zero   1

    .section .note.GNU-stack,"",@progbits