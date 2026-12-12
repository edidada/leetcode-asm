# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3903/3904. Smallest Stable Index
    # int firstStableIndex(int *nums, int numsSize, int k)
    # 不稳定度 = 前缀最大值 - 后缀最小值。先从右往左预处理后缀最小值，
    # 再从左往右维护前缀最大值并找到第一个不稳定度 <= k 的下标。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 8
fs_suf:
    .zero 100005 * 4
    .text
    .globl firstStableIndex
firstStableIndex:
    leaq fs_suf(%rip), %r8
    movl %esi, %eax
    decl %eax
    movl $2147483647, %r9d  # 后缀最小值
.LfirstStableIndexsuf:
    testl %eax, %eax
    js .LfirstStableIndexscan
    movslq %eax, %r10
    movl (%rdi,%r10,4), %r11d
    cmpl %r9d, %r11d
    jge .LfirstStableIndexkeep
    movl %r11d, %r9d
.LfirstStableIndexkeep:
    movl %r9d, (%r8,%r10,4)
    decl %eax
    jmp .LfirstStableIndexsuf
.LfirstStableIndexscan:
    xorl %ecx, %ecx
    movl $2147483648, %r9d  # 前缀最大值
.LfirstStableIndexforward:
    cmpl %esi, %ecx
    jge .LfirstStableIndexnone
    movslq %ecx, %r10
    movl (%rdi,%r10,4), %r11d
    cmpl %r9d, %r11d
    jle .LfirstStableIndexkept
    movl %r11d, %r9d
.LfirstStableIndexkept:
    movl %r9d, %eax
    subl (%r8,%r10,4), %eax
    cmpl %edx, %eax
    jle .LfirstStableIndexfound
    incl %ecx
    jmp .LfirstStableIndexforward
.LfirstStableIndexfound:
    movl %ecx, %eax
    ret
.LfirstStableIndexnone:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

