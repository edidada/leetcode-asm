# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3674. Minimum Operations to Equalize Array
    # int minOperationsEqualize(int *nums, int numsSize)
    # 统计每个值的出现次数，取最大频率。若最大频率超过一半，则需要
    # numsSize - maxFrequency 次操作，否则无法通过最少操作完成（返回 0）。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 4
equalize_counts:
    .zero 100001 * 4
    .text
    .globl minOperationsEqualize
minOperationsEqualize:
    leaq equalize_counts(%rip), %r8
    movq %rdi, %r9  # nums
    movq %r8, %rdi
    xorl %eax, %eax
    movl $100001, %ecx
    rep stosl
    xorl %ecx, %ecx
.LminOperationsEqualizecount:
    cmpl %esi, %ecx
    jge .LminOperationsEqualizemode
    movl (%r9,%rcx,4), %eax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LminOperationsEqualizecount
.LminOperationsEqualizemode:
    xorl %ecx, %ecx
    xorl %r10d, %r10d  # max frequency
.LminOperationsEqualizemode_loop:
    cmpl $100001, %ecx
    jge .LminOperationsEqualizedecide
    movl (%r8,%rcx,4), %eax
    cmpl %r10d, %eax
    jle .LminOperationsEqualizemode_next
    movl %eax, %r10d
.LminOperationsEqualizemode_next:
    incl %ecx
    jmp .LminOperationsEqualizemode_loop
.LminOperationsEqualizedecide:
    movl %r10d, %eax
    addl %eax, %eax
    cmpl %esi, %eax
    jle .LminOperationsEqualizezero
    movl %esi, %eax
    subl %r10d, %eax
    ret
.LminOperationsEqualizezero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

