# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3682. Minimum Index Sum of Common Elements
    # int minimumIndexSum(int *nums1, int *nums2, int numsSize)
    # 用下标表记录 nums1 中每个值首次出现的下标，再扫 nums2，取 i+j 的最小值。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
mi_idx:
    .zero 200001 * 4
    .text
    .globl minimumIndexSum
minimumIndexSum:
    leaq mi_idx(%rip), %r8
    xorl %ecx, %ecx
.LminimumIndexSumfill:
    cmpl $200001, %ecx
    jge .LminimumIndexSumfirst
    movl $-1, (%r8,%rcx,4)
    incl %ecx
    jmp .LminimumIndexSumfill
.LminimumIndexSumfirst:
    xorl %ecx, %ecx
.LminimumIndexSumfirst_loop:
    cmpl %edx, %ecx
    jge .LminimumIndexSumscan
    movl (%rdi,%rcx,4), %eax
    addl $100000, %eax
    cmpl $-1, (%r8,%rax,4)
    jne .LminimumIndexSumfirst_next
    movl %ecx, (%r8,%rax,4)
.LminimumIndexSumfirst_next:
    incl %ecx
    jmp .LminimumIndexSumfirst_loop
.LminimumIndexSumscan:
    movl $2147483647, %r9d
    xorl %ecx, %ecx
.LminimumIndexSumscan_loop:
    cmpl %edx, %ecx
    jge .LminimumIndexSumdone
    movl (%rsi,%rcx,4), %eax
    addl $100000, %eax
    movl (%r8,%rax,4), %r10d
    cmpl $-1, %r10d
    je .LminimumIndexSumscan_next
    movl %r10d, %r11d
    addl %ecx, %r11d
    cmpl %r9d, %r11d
    jge .LminimumIndexSumscan_next
    movl %r11d, %r9d
.LminimumIndexSumscan_next:
    incl %ecx
    jmp .LminimumIndexSumscan_loop
.LminimumIndexSumdone:
    movl %r9d, %eax
    cmpl $2147483647, %eax
    jne .LminimumIndexSumret
    movl $-1, %eax
.LminimumIndexSumret:
    ret
    .section .note.GNU-stack,"",@progbits

