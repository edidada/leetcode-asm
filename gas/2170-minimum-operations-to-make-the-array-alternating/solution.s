# LeetCode 2170. Minimum Operations to Make the Array Alternating
# int minOperationsAlternating(int *nums, int numsSize)
# 统计偶数下标与奇数下标上每个值的出现次数，各自取出现最多的两个值。
# 若两边的第一名不同则直接保留它们；否则尝试替换其中一边为第二名。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  minOperationsAlternating
    .type   minOperationsAlternating, @function
minOperationsAlternating:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n

    leaq    even_counts(%rip), %rdi
    xorl    %eax, %eax
    movl    $100001, %ecx
    cld
    rep stosl
    leaq    odd_counts(%rip), %rdi
    movl    $100001, %ecx
    rep stosl

    leaq    even_counts(%rip), %r8
    leaq    odd_counts(%rip), %r9
    xorl    %ecx, %ecx
.Lmo_count:
    cmpl    %r13d, %ecx
    jge     .Lmo_counts_done
    movl    (%r12,%rcx,4), %eax
    testl   $1, %ecx
    jnz     .Lmo_odd
    incl    (%r8,%rax,4)
    jmp     .Lmo_next
.Lmo_odd:
    incl    (%r9,%rax,4)
.Lmo_next:
    incl    %ecx
    jmp     .Lmo_count

.Lmo_counts_done:
    # 偶数下标的前两名
    xorl    %r10d, %r10d            # top1 值
    xorl    %r11d, %r11d            # top1 次数
    movl    $-1, %ebx               # top2 值
    xorl    %r14d, %r14d            # top2 次数
    xorl    %ecx, %ecx
.Lmo_even_scan:
    cmpl    $100001, %ecx
    jge     .Lmo_even_done
    movl    (%r8,%rcx,4), %eax
    cmpl    %r11d, %eax
    jle     .Lmo_even_check2
    movl    %r10d, %ebx
    movl    %r11d, %r14d
    movl    %ecx, %r10d
    movl    %eax, %r11d
    jmp     .Lmo_even_next
.Lmo_even_check2:
    cmpl    %r14d, %eax
    jle     .Lmo_even_next
    movl    %ecx, %ebx
    movl    %eax, %r14d
.Lmo_even_next:
    incl    %ecx
    jmp     .Lmo_even_scan
.Lmo_even_done:

    # 奇数下标的前两名
    xorl    %r15d, %r15d            # top1 值
    xorl    %edi, %edi              # top1 次数
    movl    $-1, %esi               # top2 值
    xorl    %edx, %edx              # top2 次数
    xorl    %ecx, %ecx
.Lmo_odd_scan:
    cmpl    $100001, %ecx
    jge     .Lmo_odd_done
    movl    (%r9,%rcx,4), %eax
    cmpl    %edi, %eax
    jle     .Lmo_odd_check2
    movl    %r15d, %esi
    movl    %edi, %edx
    movl    %ecx, %r15d
    movl    %eax, %edi
    jmp     .Lmo_odd_next
.Lmo_odd_check2:
    cmpl    %edx, %eax
    jle     .Lmo_odd_next
    movl    %ecx, %esi
    movl    %eax, %edx
.Lmo_odd_next:
    incl    %ecx
    jmp     .Lmo_odd_scan
.Lmo_odd_done:

    # evenCount = (n + 1) / 2，oddCount = n / 2
    movl    %r13d, %r12d
    incl    %r12d
    shrl    $1, %r12d
    shrl    $1, %r13d

    movl    %r12d, %eax
    subl    %r11d, %eax             # 偶数边保留 top1 的代价
    movl    %r13d, %ecx
    subl    %edi, %ecx              # 奇数边保留 top1 的代价

    cmpl    %r15d, %r10d
    je      .Lmo_same_top
    addl    %ecx, %eax
    jmp     .Lmo_ret

.Lmo_same_top:
    # 方案 A：偶数保留 top1，奇数改用 top2
    movl    %r13d, %ebx
    subl    %edx, %ebx
    addl    %eax, %ebx

    # 方案 B：奇数保留 top1，偶数改用 top2
    movl    %r12d, %edx
    subl    %r14d, %edx
    addl    %ecx, %edx

    cmpl    %edx, %ebx
    cmovg   %edx, %ebx
    movl    %ebx, %eax

.Lmo_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minOperationsAlternating, .-minOperationsAlternating

    .bss
    .align  4
even_counts:
    .zero   400004
odd_counts:
    .zero   400004

    .section .note.GNU-stack,"",@progbits