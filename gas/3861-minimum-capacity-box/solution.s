# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3861. Minimum Capacity Box
    # int minimumIndex(int *capacity, int capacitySize, int itemSize)
    # 线性扫描：容量够就比，容量更小则更新答案，相同容量保留更小下标。
    #
    # System V AMD64 ABI: rdi = capacity, esi = capacitySize, edx = itemSize
    .text
    .globl minimumIndex
minimumIndex:
    movl $-1, %r8d  # 答案下标
    movl $2147483647, %r9d  # 当前最小容量
    xorl %ecx, %ecx
.LminimumIndexloop:
    cmpl %esi, %ecx
    jge .LminimumIndexdone
    movl (%rdi,%rcx,4), %eax
    cmpl %edx, %eax
    jl .LminimumIndexnext
    cmpl %r9d, %eax
    jge .LminimumIndexnext
    movl %eax, %r9d
    movl %ecx, %r8d
.LminimumIndexnext:
    incl %ecx
    jmp .LminimumIndexloop
.LminimumIndexdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

