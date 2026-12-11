# LeetCode 2996. Smallest Missing Integer Greater Than Sequential Prefix Sum
# int missingInteger(int *nums, int numsSize)
# 先求最长的连续递增前缀和，再从该和开始寻找未在数组中出现的整数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  missingInteger
    .type   missingInteger, @function
missingInteger:
    movq    %rdi, %r8               # 保存 nums

    leaq    seen(%rip), %rdi
    xorl    %eax, %eax
    movl    $4096, %ecx
    cld
    rep stosb

    # 标记数组中出现过的值
    xorl    %ecx, %ecx
.Lmi_mark:
    cmpl    %esi, %ecx
    jge     .Lmi_marked
    movl    (%r8,%rcx,4), %eax
    leaq    seen(%rip), %rdi
    movb    $1, (%rdi,%rax)
    incl    %ecx
    jmp     .Lmi_mark

.Lmi_marked:
    # 最长连续递增前缀和
    movslq  (%r8), %r9
    movl    $1, %ecx
.Lmi_seq:
    cmpl    %esi, %ecx
    jge     .Lmi_find
    movl    -4(%r8,%rcx,4), %eax
    incl    %eax
    cmpl    (%r8,%rcx,4), %eax
    jne     .Lmi_find
    movslq  (%r8,%rcx,4), %rax
    addq    %rax, %r9
    incl    %ecx
    jmp     .Lmi_seq

.Lmi_find:
    leaq    seen(%rip), %rdi
.Lmi_search:
    cmpq    $4096, %r9
    jge     .Lmi_found
    cmpb    $0, (%rdi,%r9)
    je      .Lmi_found
    incq    %r9
    jmp     .Lmi_search

.Lmi_found:
    movl    %r9d, %eax
    ret
    .size   missingInteger, .-missingInteger

    .bss
    .align  1
seen:
    .zero   4096

    .section .note.GNU-stack,"",@progbits