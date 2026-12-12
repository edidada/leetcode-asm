# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3375. Minimum Operations to Make Array Values Equal to K
    # int minOperationsK(int *nums, int numsSize, int k)
    # 若存在小于 k 的元素则无解；否则答案为大于 k 的不同元素个数。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .text
    .globl minOperationsK
minOperationsK:
    xorl %r8d, %r8d  # i
.LminOperationsKcheck:
    cmpl %esi, %r8d
    jge .LminOperationsKcount
    cmpl %edx, (%rdi,%r8,4)
    jl .LminOperationsKfail  # 存在小于 k 的元素
    incl %r8d
    jmp .LminOperationsKcheck
.LminOperationsKcount:
    xorl %r9d, %r9d  # 不同且大于 k 的元素个数
    xorl %r8d, %r8d  # i
.LminOperationsKouter:
    cmpl %esi, %r8d
    jge .LminOperationsKdone
    movl (%rdi,%r8,4), %r10d
    cmpl %edx, %r10d
    jle .LminOperationsKnext_i  # 不大于 k，跳过
    xorl %r11d, %r11d  # 检查前面是否出现过
.LminOperationsKinner:
    cmpl %r8d, %r11d
    jge .LminOperationsKnew_value
    cmpl %r10d, (%rdi,%r11,4)
    je .LminOperationsKnext_i
    incl %r11d
    jmp .LminOperationsKinner
.LminOperationsKnew_value:
    incl %r9d
.LminOperationsKnext_i:
    incl %r8d
    jmp .LminOperationsKouter
.LminOperationsKdone:
    movl %r9d, %eax
    ret
.LminOperationsKfail:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

