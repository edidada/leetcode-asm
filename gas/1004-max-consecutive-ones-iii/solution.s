# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1004. Max Consecutive Ones III
    # int longestOnes(int* nums, int numsSize, int k)
    #
    # 滑动窗口：窗口内 0 的个数不超过 k 时一直扩右端，超了就收缩左端。
    .text
    .globl longestOnes
longestOnes:
    xorl %eax, %eax
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    xorl %r9d, %r9d
.LlongestOnesl:
    cmpl %esi, %r9d
    jge .LlongestOnesd
    movslq %r9d, %r10
    cmpl $0, (%rdi,%r10,4)
    jne .LlongestOnesnz
    incl %ecx
.LlongestOnesnz:
.LlongestOnessh:
    cmpl %edx, %ecx
    jle .LlongestOnesshd
    movslq %eax, %r10
    cmpl $0, (%rdi,%r10,4)
    jne .LlongestOnesnz2
    decl %ecx
.LlongestOnesnz2:
    incl %eax
    jmp .LlongestOnessh
.LlongestOnesshd:
    movl %r9d, %r11d
    subl %eax, %r11d
    incl %r11d
    cmpl %r8d, %r11d
    jle .LlongestOnesnx
    movl %r11d, %r8d
.LlongestOnesnx:
    incl %r9d
    jmp .LlongestOnesl
.LlongestOnesd:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

