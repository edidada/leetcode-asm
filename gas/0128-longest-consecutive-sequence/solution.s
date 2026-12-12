# LeetCode 128. Longest Consecutive Sequence
# int longestConsecutive(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 复制一份数组后排序，再线性扫描统计连续段长度（重复元素跳过）。

    .text

# int cmp_lc(const void *a, const void *b)
cmp_lc:
    movl    (%rdi), %eax
    movl    (%rsi), %ecx
    cmpl    %ecx, %eax
    jl      .Lcmp_lt
    jg      .Lcmp_gt
    xorl    %eax, %eax
    ret
.Lcmp_lt:
    movl    $-1, %eax
    ret
.Lcmp_gt:
    movl    $1, %eax
    ret

    .globl  longestConsecutive
    .type   longestConsecutive, @function
longestConsecutive:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12
    movl    %esi, %r13d
    testl   %r13d, %r13d
    jz      .Llc_zero

    movl    %r13d, %edi
    imull   $4, %edi, %edi
    call    malloc@PLT
    movq    %rax, %r14

    xorl    %ecx, %ecx
.Llc_cl:
    cmpl    %r13d, %ecx
    jge     .Llc_cl2
    movl    (%r12,%rcx,4), %eax
    movl    %eax, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Llc_cl
.Llc_cl2:
    movq    %r14, %rdi
    movl    %r13d, %esi
    movl    $4, %edx
    leaq    cmp_lc(%rip), %rcx
    call    qsort@PLT

    movl    $1, %ebx
    movl    $1, %ebp
    movl    $1, %ecx
.Llc_sl:
    cmpl    %r13d, %ecx
    jge     .Llc_sd
    movl    (%r14,%rcx,4), %edx
    movl    -4(%r14,%rcx,4), %r8d
    cmpl    %r8d, %edx
    je      .Llc_next
    leal    1(%r8d), %r9d
    cmpl    %r9d, %edx
    jne     .Llc_reset
    incl    %ebp
    jmp     .Llc_chk
.Llc_reset:
    movl    $1, %ebp
.Llc_chk:
    cmpl    %ebx, %ebp
    jle     .Llc_next
    movl    %ebp, %ebx
.Llc_next:
    incl    %ecx
    jmp     .Llc_sl
.Llc_sd:
    movq    %r14, %rdi
    call    free@PLT
    movl    %ebx, %eax
    jmp     .Llc_ret
.Llc_zero:
    xorl    %eax, %eax
.Llc_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   longestConsecutive, .-longestConsecutive

    .section .note.GNU-stack,"",@progbits